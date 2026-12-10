import 'package:elearning_afindo/data/api/api_client.dart';
import 'package:elearning_afindo/pages/course_list/widgets/course_card.dart';
import 'package:elearning_afindo/pages/course_list/widgets/skeleton_course_list.dart';
import 'package:elearning_afindo/providers/course_provider.dart';
import 'package:elearning_afindo/widgets/error_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CourseListPage extends ConsumerWidget {
  const CourseListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                      title: 'Gagal memuat kelas',
                      description: error is ApiException ?
                        error.message : 'Periksa koneksi internetmu, lalu ketuk Coba lagi.',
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
                    
                      return CourseCard(course: course);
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
