import 'package:elearning_afindo/core/routes/app_routes.dart';
import 'package:elearning_afindo/data/api/api_client.dart';
import 'package:elearning_afindo/pages/lesson_player/widgets/video_player_view.dart';
import 'package:elearning_afindo/providers/course_provider.dart';
import 'package:elearning_afindo/widgets/skeleton_lessons_list.dart';
import 'package:elearning_afindo/providers/lesson_provider.dart';
import 'package:elearning_afindo/widgets/error_view.dart';
import 'package:elearning_afindo/widgets/lessons_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LessonPlayerPage extends ConsumerStatefulWidget {
  final String lessonId;
  final String courseId;
  
  const LessonPlayerPage({
    super.key,
    required this.lessonId,
    required this.courseId,
  });

  @override
  ConsumerState<LessonPlayerPage> createState() => _LessonPlayerPageState();
}

class _LessonPlayerPageState extends ConsumerState<LessonPlayerPage> {

  @override
  Widget build(BuildContext context) {
    final courseAsync = ref.watch(courseProvider(widget.courseId));
    final playerData = ref.watch(playerDataProvider((courseId: widget.courseId, lessonId: widget.lessonId)));
    
    final courseTitle = courseAsync.maybeWhen(
      data: (course) => course.title,
      orElse: () => null
    );

    return Scaffold(
      body: SafeArea(
        child: playerData.when(
          loading: () => SkeletonLessonsList(),
          error: (error, _) => ErrorView(
            title: error is ApiException ? 
              error.message : 'Gagal memuat materi', 
            onPressed: () {
              ref.invalidate(lessonsProvider);
            }
          ),
          data: (data) { 
            if (data == null) {
              return Padding(
                padding: const EdgeInsets.only(top: 32.0),
                child: Center(
                  child: Text(
                    'Materi tidak dapat ditemukan.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black.withValues(alpha: 0.6)
                    )
                  ),
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16/9,
                  child: VideoPlayerView(
                    videoUrl: data.active.videoUrl,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.active.title,
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w600
                          )
                        ),
                        if (courseTitle != null)
                        Text(
                          courseTitle,
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Colors.black.withValues(alpha: 0.6)
                          )
                        ),
                        SizedBox(height: 24.0),
                                        
                        // list lesson/materi
                        Text(
                          'Daftar materi',
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w600
                          )
                        ),
                        LessonsList(
                          lessons: data.lessons,
                          activeLesson: data.active,
                          onTileTap: (String lessonId) {
                            GoRouter.of(context).pushReplacementNamed(
                              AppRoutes.lessonPlayer, 
                              pathParameters: {
                                'courseId': widget.courseId,
                                'lessonId': lessonId
                              });
                          },
                        )
                      ],
                    ),
                  )
                )
              ],
            );
          }
        )
      )
    );
  }
}