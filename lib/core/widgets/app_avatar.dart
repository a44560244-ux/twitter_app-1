import 'package:flutter/material.dart';

import '../consts/app_colors.dart';

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    required this.label,
    super.key,
    this.backgroundColor = AppColors.purple,
  });

  final String label;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: backgroundColor,
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
