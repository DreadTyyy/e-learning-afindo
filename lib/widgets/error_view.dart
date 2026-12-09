import 'package:material_ui/material_ui.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.title,
    this.description,
    required this.onPressed
  });

  final String title;
  final String? description;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/network-error.png',
          width: 24
        ),
        SizedBox(height: 16.0),
        
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600
          )
        ),
        SizedBox(height: 4.0),
        description != null ? 
        Text(
          description!,
          style: TextStyle(
            fontSize: 14,
            color: Colors.black.withValues(alpha: 0.6)
          )
        ) : SizedBox(),

        SizedBox(height: 16.0),
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF5D52E8),
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0)
            ),
            elevation: 0.0
          ),
          child: Text(
            'Coba lagi',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white
            )
          )
        )
      ]
    );
  }
}