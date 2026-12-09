import 'package:elearning_afindo/widgets/skeleton.dart';
import 'package:material_ui/material_ui.dart';

class SkeletonCourseCard extends StatelessWidget {
  const SkeletonCourseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Skeleton(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(
            width: double.infinity,
            height: 140
          ),
          SizedBox(height: 16.0),

          SkeletonBox(
            width: 260,
            height: 24
          ),
          SizedBox(height: 8.0),
          SkeletonBox(
            width: 144,
            height: 14
          ),
          SizedBox(height: 8.0),
          SkeletonBox(
            width: double.infinity,
            height: 16
          ),
          SizedBox(height: 8.0),
          SkeletonBox(
            width: 260,
            height: 16
          ),
        ]
      )
    );
  }
}