import 'package:elearning_afindo/widgets/skeleton.dart';
import 'package:material_ui/material_ui.dart';

class SkeletonLessonsList extends StatelessWidget {
  const SkeletonLessonsList({super.key});

  @override
  Widget build(BuildContext context) {
    return  Skeleton(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 8,
        separatorBuilder: (context, index) => const Divider(color: Color(0xFFE2E8F0), height: 1.0),
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              spacing: 16.0,
              children: [
                SkeletonBox(
                  width: 24,
                  height: 32
                ),
                Column(
                  spacing: 8.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBox(
                      width: 232,
                      height: 16
                    ),
                    SkeletonBox(
                      width: 100,
                      height: 14,
                    )
                  ]
                )
              ]
            ),
          );
        }, 
      )
    );
  }
}