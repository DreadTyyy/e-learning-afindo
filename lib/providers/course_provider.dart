import 'package:elearning_afindo/data/api/course_api.dart';
import 'package:elearning_afindo/data/repositories/course_repository.dart';
import 'package:elearning_afindo/models/course.dart';
import 'package:elearning_afindo/providers/api_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseApiProvider = Provider<CourseApi>((ref) => CourseApi(ref.watch(apiClientProvider)));
final courseRepositoryProvider = Provider<CourseRepository>((ref) => CourseRepository(ref.watch(courseApiProvider)));

final coursesProvider = FutureProvider<List<Course>>((ref) => ref.watch(courseRepositoryProvider).getCourses());
final courseProvider = FutureProvider.family<Course, String>(
  (ref, courseId) async {
    final courses = await ref.watch(coursesProvider.future);
    return courses.firstWhere((course) => course.id == courseId);
  }
);