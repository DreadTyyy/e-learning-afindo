import 'package:material_ui/material_ui.dart';

class ErrorVideoView extends StatelessWidget {
  final Function() onRetry;
  final double? opacity;

  const ErrorVideoView({
    super.key, 
    required this.onRetry,
    this.opacity = 1
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16/9,
      child: Container(
        width: double.infinity,
        color: Colors.black.withValues(alpha: 1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Terjadi kesalahan pemutaran video.',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.white
              )
            ),
            IconButton(
              padding: EdgeInsets.all(10.0),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                foregroundColor: Colors.white, 
                shape: const CircleBorder(),
              ),
              onPressed: onRetry, 
              icon: Icon(Icons.restart_alt, color: Colors.white, size: 24)
            )
          ],
        )
      ),
    );
  }
}