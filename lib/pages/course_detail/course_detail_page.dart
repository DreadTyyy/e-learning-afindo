// TODO: mengubah icon plyer

import 'package:elearning_afindo/core/routes/app_routes.dart';
import 'package:elearning_afindo/pages/course_detail/widgets/skeleton_course_card.dart';
import 'package:elearning_afindo/widgets/skeleton_lessons_list.dart';
import 'package:elearning_afindo/providers/course_provider.dart';
import 'package:elearning_afindo/providers/lesson_provider.dart';
import 'package:elearning_afindo/widgets/custom_app_bar.dart';
import 'package:elearning_afindo/widgets/error_view.dart';
import 'package:elearning_afindo/widgets/lessons_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CourseDetailPage extends ConsumerStatefulWidget {
  final String courseId;

  const CourseDetailPage({
    super.key,
    required this.courseId
  });

  @override
  ConsumerState<CourseDetailPage> createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends ConsumerState<CourseDetailPage> {

  @override
  Widget build(BuildContext context) {
    final courseAsync = ref.watch(courseProvider(widget.courseId));
    final lessonsAsync = ref.watch(lessonsProvider(widget.courseId));

    if (courseAsync.hasError && lessonsAsync.hasError) {
      return Scaffold(
        appBar: CustomAppBar(title: 'Detail Kursus'),
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ErrorView(
              title: 'Koneksi Terputus',
              description: 'Periksa koneksi internetmu, lalu ketuk Coba lagi.',
              onPressed: () {
                ref.invalidate(coursesProvider);
                ref.invalidate(lessonsProvider);
              }
            ),
          ),
        )
      );
    }
    
    return Scaffold(
      appBar: CustomAppBar(title: 'Detail Kursus'),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: courseAsync.when(
                      loading: () => [SkeletonCourseCard()],
                      error: (error, stackTrace) => [Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: ErrorView(
                          title: 'Gagal memuat informasi kursus',
                          description: 'Periksa koneksi internetmu, lalu ketuk Coba lagi.',
                          onPressed: () {
                            ref.invalidate(coursesProvider);
                          }
                        ),
                      )],
                      data: (course) {
                        return [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.network(
                              course.thumbnailUrl ?? '',
                              width: double.infinity,
                              height: 140,
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              semanticLabel: 'Cover Kursus',
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Color(0xFFDDDDDD),
                                  width: double.infinity,
                                  height: 140,
                                  child: Center(child: Icon(Icons.broken_image, size: 48, color: Colors.grey))
                                );
                              }
                            ),
                          ),
                          SizedBox(height: 16.0),
                      
                          Text(
                            course.title,
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w600
                            )
                          ),
                          SizedBox(height: 8.0),
                          Text(
                            course.instructor,
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: Colors.black.withValues(alpha: 0.6)
                            )
                          ),
                          SizedBox(height: 8.0),
                          Text(
                            course.description,
                            style: TextStyle(
                              fontSize: 14.0,
                            )
                          ),
                        ];
                      }
                    )
                  ),
                  
                  // list lessons
                  SizedBox(height: 16.0),
                  Text(
                    'Daftar materi',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600
                    )
                  ),
                ]
              ),
            ),
        
            lessonsAsync.when(
              loading: () => SkeletonLessonsList(),
              error: (error, stackTrace) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ErrorView(
                  title: 'Gagal memuat dafta materi',
                  description: 'Periksa koneksi internetmu, lalu ketuk Coba lagi.',
                  onPressed: () {
                    ref.invalidate(lessonsProvider);
                  }
                ),
              ),
              data: (lessons) {
                return LessonsList(
                  lessons: lessons,
                  onTileTap: (String lessonId) {
                    GoRouter.of(context).pushNamed(
                      AppRoutes.lessonPlayer, 
                      pathParameters: {
                        'courseId': widget.courseId,
                        'lessonId': lessonId
                      },
                    );
                  },
                );
              }
            )
          ],
        ),
      ),
    );
  }
}