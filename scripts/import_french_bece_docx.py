from pathlib import Path
import sys
ROOT=Path(__file__).resolve().parents[1]
import re,json,csv,hashlib,zipfile,xml.etree.ElementTree as E
path=Path(sys.argv[1]);ns={'w':'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
with zipfile.ZipFile(path) as z:
 root=E.fromstring(z.read('word/document.xml'));lines=[''.join(t.text or '' for t in p.findall('.//w:t',ns)) for p in root.findall('.//w:p',ns)]
mapping={r['content_standard'].rsplit('.',1)[0]:r for r in csv.DictReader((ROOT/'docs/french_document_gemini_comparison.csv').open())}
starts=[i for i,l in enumerate(lines) if re.fullmatch(r'Curriculum code B[789]\.\d+\.\d+',l)]
records=[];issues=[];contexts=[]
for j,i in enumerate(starts):
 code=lines[i].split()[-1];maprow=mapping[code];doc=maprow['document'];g,s,ss=map(int,re.findall(r'\d+',doc));title=lines[i-1].split(': ',1)[1];strandtitle=lines[i-2].split(': ',1)[1];key=f'French JHS{g} s{s} ss{ss} - {title}'
 end=starts[j+1]-2 if j+1<len(starts) else len(lines)
 # Remove only the next grade/strand/substrand headers from this record's tail.
 chunk=lines[i+1:end]
 while chunk and (not chunk[-1].strip() or re.match(r'^(Basic [789] \(JHS|Strand \d+:|Sub-strand \d+:)',chunk[-1])):chunk.pop()
 sec2=chunk.index('SECTION 2: THEORY');obj=chunk[chunk.index('SECTION 1: OBJECTIVES')+1:sec2];theory=chunk[sec2+1:]
 quizzes=[];theories=[]
 if any('No BECE objective question' in l for l in obj):assert not any(re.match(r'^\d+\.',l) for l in obj)
 else:
  ki=obj.index('Final Answer Key');ei=obj.index('Answer Explanations')
  keys={int(m[1]):ord(m[2])-65 for l in obj[ki+1:ei] if (m:=re.fullmatch(r'(\d+)\.\s*([ABCD])',l))}
  exps={};n=None
  for l in obj[ei+1:]:
   if m:=re.match(r'^(\d+)\.\s*(.*)',l):n=int(m[1]);assert n not in exps;exps[n]=m[2]
   elif l.strip() and n is not None:exps[n]+='\n\n'+l
  current=None;active='';bounds=None;pending=[]
  def finish():
   if current is None:return
   assert len(current['options'])==4,(doc,current['n'],'options',current['options'])
   n=current['n'];assert n in keys,(doc,n,'key');assert n in exps,(doc,n,'explanation')
   quizzes.append(dict(question=current['question'],options=current['options'],correctIndex=keys[n],difficulty='Medium',explanation=exps[n]))
  for l in obj[:ki]:
   if not l.strip():continue
   m=re.match(r'^(\d+)\.\s*(.+)',l)
   if m:
    finish();n=int(m[1])
    if pending:
     active='\n\n'.join(pending);pending=[];bm=re.search(r'[Qq]uestions?\s+(\d+)\s*(?:to|[-–])\s*(\d+)',active);bounds=tuple(map(int,bm.groups())) if bm else None;contexts.append(dict(group=doc,first=n,bounds=bounds,text=active))
    if bounds and not bounds[0]<=n<=bounds[1]:active='';bounds=None
    current={'n':n,'question':(active+'\n\n' if active else '')+l,'options':[]};continue
   options=list(re.finditer(r'(?:^|\t)\s*([ABCD])\.\s*',l))
   if options:
    assert current,(doc,'option without question',l)
    for oi,o in enumerate(options):
     assert ord(o[1])-65==len(current['options']),(doc,current['n'],'option order',l)
     current['options'].append(l[o.end():options[oi+1].start() if oi+1<len(options) else len(l)])
   elif current and len(current['options'])<4:current['question']+='\n\n'+l
   else:pending.append(l)
  finish();assert not pending,(doc,'unassigned objective context',pending)
  assert len(quizzes)==len(keys)==len(exps),(doc,'counts',len(quizzes),len(keys),len(exps))
 if not any('No BECE theory question' in l for l in theory):
  # One source exam/exercise group is one theory card; all related subparts stay together.
  heads=[i for i,l in enumerate(theory) if re.match(r'^BECE\s+\d{4}',l)]
  assert heads and not any(l.strip() for l in theory[:heads[0]]),(doc,'theory prefix')
  for hi,h in enumerate(heads):
   block=theory[h:heads[hi+1] if hi+1<len(heads) else len(theory)];answers=[i for i,l in enumerate(block) if l=='Answer:'];assert answers,(doc,block[:3])
   prompts=block[:answers[0]];fullanswer=block[:];
   for ai,a in enumerate(answers[:-1]):
    nexta=answers[ai+1];between=block[a+1:nexta]
    candidates=[n for n,l in enumerate(between) if re.match(r'^\([a-z]\)\s',l)]
    assert candidates,(doc,'cannot identify next subpart',between[-8:])
    part_start=candidates[-1]
    context_heads=[n for n,l in enumerate(between[:part_start]) if re.match(r'^(?:Instruction:|Exercise\s+[A-Z0-9]|Group\s+\d+|For questions\s+\d+)',l)]
    if context_heads:
     part_start=context_heads[0]
    prompts.extend(between[part_start:])
   theories.append(dict(scenario='\n\n'.join(l for l in prompts if l.strip()),answer='\n\n'.join(l for l in fullanswer if l.strip()),explanation=''))
 records.append(dict(key=key,grade=g,strand=s,substrand=ss,source_curriculum_code=code,strand_title=strandtitle,substrand_title=title,objectives=quizzes,theory=theories))
print('French BECE groups',len(records),'objectives',sum(len(r['objectives']) for r in records),'theory groups',sum(len(r['theory']) for r in records),'passage contexts',len(contexts))
(ROOT/'test/fixtures/french_bece_source.json').write_text(json.dumps(dict(source_file=str(path),source_sha256=hashlib.sha256(path.read_bytes()).hexdigest(),records=records,passage_contexts=contexts),ensure_ascii=False,indent=2)+'\n')
