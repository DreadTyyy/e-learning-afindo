import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
  });

  final String title;
  final bool showBackButton;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final canGoBack = showBackButton && context.canPop();
    return AppBar(
      title: Text(
        'Detail Kelas',
        style: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.w600
        )
      ),
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      leading: canGoBack ? IconButton(
        icon: Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {
          GoRouter.of(context).pop();
        },
      ) : null,
    );
  }
}
