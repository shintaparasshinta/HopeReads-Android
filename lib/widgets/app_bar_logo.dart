import 'package:flutter/material.dart';

class AppBarLogo extends StatelessWidget implements PreferredSizeWidget {
  const AppBarLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: Image.asset(
        'assets/images/logo.png',
        height: 50, 
        fit: BoxFit.contain,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
