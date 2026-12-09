import 'package:elearning_afindo/core/routes/app_routes.dart';
import 'package:elearning_afindo/pages/course_list/widgets/skeleton_course_list.dart';
import 'package:elearning_afindo/providers/course_provider.dart';
import 'package:elearning_afindo/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CourseListPage extends ConsumerStatefulWidget {
  const CourseListPage({super.key});

  @override
  ConsumerState<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends ConsumerState<CourseListPage> {
  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(coursesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Selamat Datang, Afindo',
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600
          )
        ),
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        surfaceTintColor: Colors.transparent,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilihan kelas untuk Anda',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.w600
                )
              ),
        
              coursesAsync.when(
                skipLoadingOnRefresh: false,
                loading: () => SkeletonCourseList(),
                error: (error, _) => Padding(
                  padding: const EdgeInsets.only(top: 64.0),
                  child: Center(
                    child: ErrorView(
                      title: 'Koneksi Terputus',
                      description: 'Periksa koneksi internetmu, lalu ketuk Coba lagi.',
                      onPressed: () {
                        ref.invalidate(coursesProvider);
                      }
                    ),
                  ),
                ),
                data: (courses) {
                  if (courses.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 64.0),
                      child: Center(
                        child: Column(
                          children: [
                            Text(
                              'Belum ada kursus',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600
                              )
                            ),
                            SizedBox(height: 4.0),
                            Text(
                              'Kursus yang tersedia akan tampil di sini.',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black.withValues(alpha: 0.6)
                              )
                            )
                          ],
                        ),
                      ),
                    );
                  }
                  
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: courses.length,
                    separatorBuilder: (context, index) => const Divider(color: Color(0xFFE2E8F0), height: 1.0),
                    itemBuilder: (context, index) {
                      final course = courses[index];
                    
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            GoRouter.of(context).pushNamed(AppRoutes.courseDetail, pathParameters: {'courseId': course.id});
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Stack(
                                  children: [
                                    // TODO: Create default cover image for course if thumbnailUrl is null
                                    Image.network(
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
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: 0.6),
                                          borderRadius: BorderRadius.only(topLeft: Radius.circular(8.0))
                                        ),
                                        child: Text(
                                          '${course.totalLessons} Materi',
                                          style: TextStyle(
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white
                                          )
                                        )
                                      )
                                    )
                                  ],
                                ),
                              ),
                          
                              SizedBox(height: 8.0),
                              Text(
                                course.title,
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600
                                )
                              ),
                              Text(
                                course.instructor,
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black.withValues(alpha: 0.6)
                                )
                              ),
                            ]
                          ),
                        ),
                      );
                    }, 
                  );
                }
              )
            ]
          ),
        ),
      ),
    );
  }
}
