import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/resend_otp_code.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedSwitcher(
          duration: AppConstants.animationDuration,
          transitionBuilder: (child, animation) {
            return SizeTransition(
              sizeFactor: animation,
              axis: Axis.horizontal,
              child: child,
            );
          },
          child: widget.leftSeconds != 0 ? const ResendOtpText() : const SizedBox(),
        ),
        AnimatedSwitcher(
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
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(10, 4, 6, 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: AppColors.dodgerBlue,
                    ),
                    child: Row(
                      children: [
                        Text(
                          context.localize(NavigatorLocaleKeys.send_back),
                          style: context.textTheme.titleSmall?.copyWith(
                            fontSize: 13,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(width: 4),
                        AnimatedBuilder(
                          animation: rotationController,
                          builder: (BuildContext context, Widget? child) {
                            return Transform.rotate(
                              angle: rotationController.value * 2 * 3.14,
                              child: child,
                            );
                          },
                          child: SvgPicture.asset(AppIcons.refresh),
                        ),
                      ],
                    ),
                  ),
                )
              : Container(
                  height: 24,
                  margin: const EdgeInsets.only(left: 8),
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: widget.leftSeconds < 20 ? AppColors.amaranth.withOpacity(.12) : AppColors.solitude,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    MyFunctions.getFormattedTimerTime(widget.leftSeconds),
                    style: context.textTheme.titleMedium
                        ?.copyWith(fontSize: 12, color: widget.leftSeconds < 20 ? AppColors.amaranth : null),
                  ),
                ),
        ),
      ],
    );
  }
}
