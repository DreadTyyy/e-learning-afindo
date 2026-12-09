import 'dart:async';

import 'package:elearning_afindo/data/api/lesson_api.dart';
import 'package:elearning_afindo/data/repositories/lesson_repository.dart';
import 'package:elearning_afindo/models/lesson.dart';
import 'package:elearning_afindo/providers/api_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef PlayerData = ({
  List<Lesson> lessons,
  Lesson active,
  Lesson? next,
  Lesson? prev
});

final lessonApiProvider = Provider<LessonApi>((ref) => LessonApi(ref.watch(apiClientProvider)));
final lessonRepositoryProvider = Provider<LessonRepository>((ref) => LessonRepository(ref.watch(lessonApiProvider)));

final lessonsProvider = FutureProvider.autoDispose.family<List<Lesson>, String>(
  (ref, courseId) async {
    final repository = ref.watch(lessonRepositoryProvider);
    final lessons = await repository.getLessons(courseId);

    final link = ref.keepAlive();
    final timer = Timer(Duration(minutes: 2), link.close); // data akan menghilang setelah 2 menit tidak digunakan
    ref.onDispose(timer.cancel);

    return lessons;
  }
);

final playerDataProvider = Provider.autoDispose.family<AsyncValue<PlayerData?>, ({String courseId, String lessonId})>(
  (ref, key) {
    return ref.watch(lessonsProvider(key.courseId)).whenData((lessons) {
      final index = lessons.indexWhere((lesson) => lesson.id == key.lessonId);
      if (index == -1) return null;

      return (
        lessons: lessons,
        active: lessons[index],
        next: index + 1 < lessons.length ? lessons[index + 1] : null,
        prev: index - 1 >= 0 ? lessons[index - 1] : null
      );
    });
  }
);
