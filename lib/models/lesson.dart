class Lesson {
  final String id;
  final String title;
  final String videoUrl;
  final Duration duration;

  const Lesson({
    required this.id,
    required this.title,
    required this.videoUrl,
    required this.duration
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      videoUrl: json['videoUrl'] as String,
      duration: Duration(seconds: json['duration'] as int? ?? 0),
    );
  }
}
