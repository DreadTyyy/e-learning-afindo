import 'package:elearning_afindo/pages/course_detail/course_detail_page.dart';
import 'package:elearning_afindo/pages/course_list/course_list_page.dart';
import 'package:elearning_afindo/pages/lesson_player/lesson_player_page.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const courseList = 'course-list';
  static const courseDetail = 'course-detail';
  static const lessonPlayer = 'lesson-player';
}

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(name: AppRoutes.courseList, path: '/', builder: (context, state) => const CourseListPage()),
    GoRoute(name: AppRoutes.courseDetail, path: '/detail/:courseId', builder: (context, state) => CourseDetailPage(
      courseId: state.pathParameters['courseId']!
    )),
    GoRoute(
      name: AppRoutes.lessonPlayer, 
      path: '/courses/:courseId/lessons/:lessonId', 
      pageBuilder: (context, state) {
        final courseId = state.pathParameters['courseId']!;
        final lessonId = state.pathParameters['lessonId']!;

        return NoTransitionPage(
          key: state.pageKey,
          child: LessonPlayerPage(
            courseId: courseId,
            lessonId: lessonId,
          ),
        );
      },
    ),
  ]
);
