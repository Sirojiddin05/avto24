import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';

class LikeAnimation extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final Duration duration;
  final String usefulText;
  final bool isLiked;

  const LikeAnimation({
    required this.child,
    required this.usefulText,
    required this.onTap,
    required this.isLiked,
    this.duration = const Duration(milliseconds: 200),
    Key? key,
  }) : super(key: key);

  @override
  State<LikeAnimation> createState() => _LikeAnimationState();
}

class _LikeAnimationState extends State<LikeAnimation>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _rotateController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;
  double turns = 0;

  @override
  void initState() {
    _scaleController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _rotateController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _scaleAnimation = Tween<double>(
      begin: 1,
      end: 1.5,
    ).animate(
      CurvedAnimation(
        curve: Curves.decelerate,
        parent: _scaleController,
      ),
    );
    _rotateAnimation = Tween<double>(
      begin: 0,
      end: .65,
    ).animate(
      CurvedAnimation(
        curve: Curves.decelerate,
        parent: _rotateController,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          widget.onTap();
          HapticFeedback.heavyImpact();
          _scaleController.forward().then((value) {
            _scaleController.reverse();
          });
          _rotateController.forward().then((value) {
            _rotateController.reverse();
          });
        },
        child: Row(
          children: [
            Text(widget.usefulText,
                style: context.textTheme.labelMedium!.copyWith(
                    color: widget.isLiked
                        ? AppColors.dodgerBlue1
                        : AppColors.secondaryText)),
            ScaleTransition(
              scale: _scaleAnimation,
              child: AnimatedBuilder(
                animation: _rotateAnimation,
                builder: (BuildContext context, Widget? child) {
                  return Transform.rotate(
                    angle: _rotateAnimation.value,
                    child: widget.child,
                  );
                },
              ),
            ),
          ],
        ),
      );
}
