import 'dart:math';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class PaginatorPreloader extends StatefulWidget {
  const PaginatorPreloader({super.key});

  @override
  State<PaginatorPreloader> createState() => _PaginatorPreloaderState();
}

class _PaginatorPreloaderState extends State<PaginatorPreloader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(seconds: 1), vsync: this)..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (ctx, child) {
            return Transform.rotate(
              angle: _controller.value * pi,
              child: child,
            );
          },
          child: SvgPicture.asset(
            AppConstants.icons.loader,
            package: AppConstants.packageImage,
            colorFilter: const ColorFilter.mode(AppColors.grey, BlendMode.srcIn),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
