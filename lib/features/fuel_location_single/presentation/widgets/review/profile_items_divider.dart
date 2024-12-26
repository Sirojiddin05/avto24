import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class ProfileItemsDivider extends StatelessWidget {
  const ProfileItemsDivider({super.key, this.indent, this.height, this.color});

  final double? indent;
  final double? height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color ?? AppColors.lavender,
      thickness: 1,
      height: height ?? 1,
      indent: indent ?? 48,
    );
  }
}
