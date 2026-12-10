import 'package:material_ui/material_ui.dart';

class PlaceholderVideoView extends StatelessWidget {
  const PlaceholderVideoView({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16/9,
      child: Container(
        color: Colors.black,
        child: Center(child: CircularProgressIndicator(color: Colors.grey.shade200,))
      ),
    );
  }
}