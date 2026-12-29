import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key, this.appbarHeight = 0});

  final double appbarHeight;

  @override
  Widget build(BuildContext context) {
    return Material();
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + appbarHeight);


}

