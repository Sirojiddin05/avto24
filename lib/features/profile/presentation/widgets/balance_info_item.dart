import 'dart:math';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BalanceInfoItem extends StatelessWidget {
  final String balance;
  final bool isMain;
  final VoidCallback onTap;

  const BalanceInfoItem({
    super.key,
    required this.balance,
    required this.isMain,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isMain,
      child: WCustomTappableButton(
        onTap: onTap,
        borderRadius: isMain
            ? const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              )
            : BorderRadius.circular(12),
        rippleColor: AppColors.white.withAlpha(50),
        child: Stack(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: AppColors.dodgerBlue,
                borderRadius: isMain
                    ? const BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      )
                    : BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    left: 0,
                    right: 0,
                    child: SvgPicture.asset(
                      AppConstants.icons.balancePattern,
                      package: AppConstants.packageImage,
                      fit: BoxFit.cover,
                      color: AppColors.white.withOpacity(0.07),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: isMain ? 8 : 10, horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.localize(NavigatorLocaleKeys.balance),
                          style: context.textTheme.labelMedium
                              ?.copyWith(color: AppColors.white.withOpacity(0.8), fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$balance UZS',
                          style: context.textTheme.headlineMedium?.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -20,
                    right: 0,
                    child: Transform.rotate(
                      angle: -pi / 10,
                      child: Image.asset(
                        AppConstants.images.balanceWallet,
                        package: AppConstants.packageImage,
                        fit: BoxFit.fitWidth,
                        height: 110,
                        width: 110,
                        // color: AppColors.white.withOpacity(0.07),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
