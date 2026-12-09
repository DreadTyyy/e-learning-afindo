import 'package:elearning_afindo/data/api/course_api.dart';
import 'package:elearning_afindo/models/course.dart';

class CourseRepository {
  CourseRepository(this._courseApi);
  final CourseApi _courseApi;

  Future<List<Course>> getCourses() async {
    final rawCourses = await _courseApi.fetchCourses();
    return rawCourses.map((json) => Course.fromJson(json)).toList();
  }
}
