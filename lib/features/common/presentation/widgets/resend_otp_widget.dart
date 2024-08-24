import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';

class ResendOtpWidget extends StatefulWidget {
  final int leftSeconds;
  final VoidCallback onResend;
  final bool isResendStatusInProgress;
  const ResendOtpWidget({
    super.key,
    required this.leftSeconds,
    required this.onResend,
    this.isResendStatusInProgress = false,
  });

  @override
  State<ResendOtpWidget> createState() => _ResendOtpWidgetState();
}

class _ResendOtpWidgetState extends State<ResendOtpWidget> with SingleTickerProviderStateMixin {
  late final AnimationController rotationController;
  @override
  void initState() {
    super.initState();
    rotationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    if (widget.isResendStatusInProgress) {
      rotationController
        ..forward()
        ..repeat();
    }
  }

  @override
  void didUpdateWidget(covariant ResendOtpWidget oldWidget) {
    if (oldWidget.isResendStatusInProgress == widget.isResendStatusInProgress) {
      return;
    }
    if (widget.isResendStatusInProgress) {
      rotationController.reset();
      rotationController.repeat();
    } else {
      rotationController.forward(from: rotationController.value);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppConstants.animationDuration,
      transitionBuilder: (child, animation) {
        return SizeTransition(
          sizeFactor: animation,
          axis: Axis.horizontal,
          child: ScaleTransition(
            scale: animation,
            child: child,
          ),
        );
      },
      child: widget.leftSeconds == 0
          ? GestureDetector(
              onTap: widget.onResend,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: AnimatedBuilder(
                  animation: rotationController,
                  builder: (BuildContext context, Widget? child) {
                    return Transform.rotate(
                      angle: rotationController.value * 2 * 3.14,
                      child: child,
                    );
                  },
                  child: SvgPicture.asset(
                    AppIcons.resend,
                  ),
                ),
              ),
            )
          : Container(
              padding: const EdgeInsets.only(left: 4, top: 2),
              width: 42,
              alignment: Alignment.center,
              child: Text(
                MyFunctions.getFormattedTimerTime(widget.leftSeconds),
                style: context.textTheme.titleMedium?.copyWith(fontSize: 13),
              ),
            ),
    );
  }
}
