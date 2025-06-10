import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AnimatedLocationIcon extends StatefulWidget {
  final Color? color;

  const AnimatedLocationIcon({super.key, this.color});

  @override
  State<AnimatedLocationIcon> createState() => _AnimatedLocationIconState();
}

class _AnimatedLocationIconState extends State<AnimatedLocationIcon> with TickerProviderStateMixin {
  late final AnimationController _iconAnimationController;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _iconAnimationController = AnimationController(
        vsync: this, duration: AppConstants.animationDuration, reverseDuration: const Duration(milliseconds: 600))
      ..forward()
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _iconAnimationController.reverse();
        } else if (status == AnimationStatus.dismissed) {
          _iconAnimationController.forward();
        }
      });
    _animation = Tween<double>(
      begin: 0.5, // Starting scale
      end: 1, // Ending scale
    ).animate(
      CurvedAnimation(
        curve: Curves.decelerate,
        parent: _iconAnimationController,
      ),
    );
  }

  @override
  void dispose() {
    _iconAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      width: 24,
      child: Stack(
        children: [
          SvgPicture.asset(
            package: AppConstants.packageImage,
            AppConstants.icons.myLocationOutlined,
            color: widget.color,
          ),
          ScaleTransition(
            scale: _animation,
            child: SvgPicture.asset(
              package: AppConstants.packageImage,
              AppConstants.icons.myLocationCenter,
              color: widget.color,
            ),
          ),
        ],
      ),
    );
  }
}
