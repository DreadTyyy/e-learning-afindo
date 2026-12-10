import 'package:elearning_afindo/core/utils/duration_formatters.dart';
import 'package:elearning_afindo/models/lesson.dart';
import 'package:material_ui/material_ui.dart';

class LessonsList extends StatelessWidget {
  const LessonsList({
    super.key,
    required this.lessons,
    required this.onTileTap,
    this.activeLesson
  });

  final List<Lesson> lessons;
  final Function(String lessonId) onTileTap;
  final Lesson? activeLesson;

  @override
  Widget build(BuildContext context) {
    if (lessons.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 32.0),
        child: Center(
          child: Text(
            'Materi pada kelas ini belum tersedia.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black.withValues(alpha: 0.6)
            )
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: lessons.length,
      separatorBuilder: (context, index) => const Divider(color: Color(0xFFE2E8F0), height: 1.0),
      itemBuilder: (context, index) {
        final lesson = lessons[index];
    
        return InkWell(
          splashColor: Colors.grey.withValues(alpha: 0.1),
          highlightColor: Colors.grey.withValues(alpha: 0.05),
          onTap: () {
            if (activeLesson?.id != lesson.id) {
              onTileTap(lesson.id);
            }
          },
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
            tileColor: activeLesson?.id == lesson.id 
              ? Color(0xFFEFEEFD) 
              : Colors.transparent,
            leading: Text(
              (index + 1).toString().padLeft(2, '0'),
              style: TextStyle(
                color: activeLesson?.id == lesson.id 
                  ? Color(0xFF5D52E8) 
                  : Colors.black.withValues(alpha: 0.6),
                fontSize: 14.0,
                fontWeight: FontWeight.w500
              )
            ),
            title: Text(
              lesson.title,
              style: TextStyle(
                color: activeLesson?.id == lesson.id 
                  ? Color(0xFF5D52E8) 
                  : Colors.black,
                fontSize: 14.0,
                fontWeight: FontWeight.w500
              )
            ),
            subtitle: Text(
              'Video ${durationFormatters(lesson.duration)}',
              style: TextStyle(
                fontSize: 12.0,
                color: Colors.black.withValues(alpha: 0.6)
              )
            ),
            trailing: Icon(
              Icons.play_circle_outline,
              color: activeLesson?.id == lesson.id 
                ? Color(0xFF5D52E8) 
                : Colors.black
            ),
          ),
        );
      }
    );
  }
}