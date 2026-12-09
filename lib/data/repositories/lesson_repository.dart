import 'package:elearning_afindo/data/api/lesson_api.dart';
import 'package:elearning_afindo/models/lesson.dart';

class LessonRepository {
  LessonRepository(this._lessonApi);
  final LessonApi _lessonApi;

  Future<List<Lesson>> getLessons(String courseId) async {
    final rawLessons = await _lessonApi.fetchLessons(courseId);
    return rawLessons.map((json) => Lesson.fromJson(json)).toList();
  }
}
