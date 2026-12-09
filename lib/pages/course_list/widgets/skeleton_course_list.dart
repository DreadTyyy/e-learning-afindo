import 'package:elearning_afindo/widgets/skeleton.dart';
import 'package:material_ui/material_ui.dart';

class SkeletonCourseList extends StatelessWidget {
  const SkeletonCourseList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: Skeleton(
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          separatorBuilder: (context, index) => const Divider(color: Color(0xFFE2E8F0), height: 1.0),
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.0,
                children: [
                  SkeletonBox(
                    width: double.infinity,
                    height: 140
                  ),
                  SkeletonBox(
                    width: 140,
                    height: 16
                  ),
                  SkeletonBox(
                    width: 90,
                    height: 14,
                  )
                ]
              ),
            );
          }, 
        )
      ),
    );
  }
}