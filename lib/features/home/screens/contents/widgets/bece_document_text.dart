import 'package:flutter/material.dart';

/// Keeps imported BECE wording and indentation literal, with original source
/// diagrams at their positions in the question or answer.
class BeceDocumentText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign textAlign;

  const BeceDocumentText({
    super.key,
    required this.text,
    required this.style,
    this.textAlign = TextAlign.start,
  });

  static final _image = RegExp(
    r'!\[([^\]]*)\]\((assets/images/(?:Computing|CreativeArts)/bece/[^)]+\.png)\)',
  );

  @override
  Widget build(BuildContext context) {
    final matches = _image.allMatches(text).toList();
    if (matches.isEmpty) {
      return Text(text, style: style, textAlign: textAlign);
    }

    final children = <Widget>[];
    var offset = 0;
    for (final match in matches) {
      if (match.start > offset) {
        children.add(
          Text(
            text.substring(offset, match.start),
            style: style,
            textAlign: textAlign,
          ),
        );
      }
      children.add(
        Image.asset(
          match.group(2)!,
          semanticLabel: match.group(1),
          fit: BoxFit.contain,
        ),
      );
      offset = match.end;
    }
    if (offset < text.length) {
      children.add(
        Text(text.substring(offset), style: style, textAlign: textAlign),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
