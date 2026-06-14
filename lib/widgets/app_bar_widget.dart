import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {

  final String title;
  final bool centerTitle;
  final bool showBackButton;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;

  const AppBarWidget({
    super.key,
    required this.title,
    this.centerTitle = true,
    this.showBackButton = true,
    this.actions,
    this.bottom,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),

      centerTitle: centerTitle,

      automaticallyImplyLeading:
      showBackButton,

      backgroundColor:
      backgroundColor,

      elevation: 0,

      actions: actions,

      bottom: bottom,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(
        kToolbarHeight +
            (bottom?.preferredSize.height ??
                0),
      );
}