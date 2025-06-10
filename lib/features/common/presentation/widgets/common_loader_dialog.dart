import 'dart:math';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

showCommonLoaderDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return const PopScope(
        canPop: false,
        child: Center(child: AnimatedLoaderIndicator()),
      );
    },
  );
}

class AnimatedLoaderIndicator extends StatefulWidget {
  const AnimatedLoaderIndicator({super.key});

  @override
  State<AnimatedLoaderIndicator> createState() => _AnimatedLoaderIndicatorState();
}

class _AnimatedLoaderIndicatorState extends State<AnimatedLoaderIndicator> with TickerProviderStateMixin {
  late AnimationController _iconAnimationController;

  @override
  void initState() {
    super.initState();
    _iconAnimationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))..repeat();
  }

  @override
  void dispose() {
    _iconAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      width: 32,
      child: AnimatedBuilder(
        animation: _iconAnimationController,
        builder: (context, child) {
          return Transform.rotate(
            angle: _iconAnimationController.value * pi,
            child: child,
          );
        },
        child: SvgPicture.asset(
          package: AppConstants.packageImage,
          AppConstants.icons.loaderIndicator,
          color: Colors.white,
        ),
      ),
    );
  }
}
