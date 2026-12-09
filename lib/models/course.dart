class Course {
  final String id;
  final String title;
  final String description;
  final String instructor;
  final String? thumbnailUrl;
  final int totalLessons;

  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
    this.thumbnailUrl,
    required this.totalLessons,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      instructor: json['instructor'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      totalLessons: json['totalLessons'] as int? ?? 0,
    );
  }
}