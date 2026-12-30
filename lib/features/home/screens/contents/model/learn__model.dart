class LearnPart {
  final String imagePath;
  final String audioPath;
  final String? videoPath;
  final String? text;

  LearnPart({
    required this.imagePath,
    required this.audioPath,
    this.videoPath,
    this.text,
  });
}

class LearnModel {
  final List<LearnPart> parts;

  LearnModel({required this.parts});
}
