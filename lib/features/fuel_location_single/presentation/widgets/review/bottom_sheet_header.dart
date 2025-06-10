import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/activity_indicator.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomSheetHeader extends StatelessWidget {
  final String title;
  final bool hasArrowLeft;
  final bool hasCloseIcon;
  final bool centerTitle;
  final VoidCallback? onBackTap;
  final TextStyle? titleStyle;
  final bool isCloseLoading;

  const BottomSheetHeader(
      {required this.title,
      this.hasArrowLeft = true,
      this.centerTitle = false,
      this.hasCloseIcon = true,
      this.titleStyle,
      this.onBackTap,
      super.key,
      this.isCloseLoading = false});

  /// --- Widgets ---

  Widget closeIcon(BuildContext context) => Row(
        children: [
          WScaleAnimation(
            onTap: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SvgPicture.asset(
                AppConstants.icons.close,
                package: AppConstants.packageImage,
                height: 20,
                width: 20,
              ),
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      if (hasArrowLeft) ...{
        const SizedBox(width: 12),
        WScaleAnimation(
          onTap: onBackTap ??
              () {
                Navigator.pop(context);
              },
          child: SvgPicture.asset(
            AppConstants.icons.arrowLeft,
            package: AppConstants.packageImage,
            width: 24,
            height: 24,
            color: AppColors.tangaroa,
          ),
        ),
      },
      const SizedBox(width: 16),
      if (centerTitle) ...{
        Expanded(
            child: Center(
                child: isCloseLoading
                    ? const ActivityIndicator(padding: EdgeInsets.all(16))
                    : Text(title,
                        style: titleStyle ??
                            Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20)))),
      } else ...{
        isCloseLoading
            ? const ActivityIndicator(padding: EdgeInsets.all(16))
            : Text(title,
                style: titleStyle ??
                    Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 20)),
        const Spacer(),
      },
      if (hasCloseIcon) closeIcon(context)
    ]);
  }
}
