import 'package:elearning_afindo/core/routes/app_routes.dart';
import 'package:elearning_afindo/models/course.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  
  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: InkWell(
        splashColor: Colors.grey.withValues(alpha: 0.1),
        highlightColor: Colors.grey.withValues(alpha: 0.05),
        onTap: () {
          context.pushNamed(AppRoutes.courseDetail, pathParameters: {'courseId': course.id});
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Stack(
                children: [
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
  }
}