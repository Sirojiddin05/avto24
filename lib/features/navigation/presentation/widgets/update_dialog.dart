import 'dart:io';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:url_launcher/url_launcher_string.dart';

class UpdateDialog extends StatelessWidget {
  final bool isRequired;

  const UpdateDialog({super.key, required this.isRequired});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isRequired,
      child: Center(
        child: Container(
          width: context.sizeOf.width * .68,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AssetBundleWrapper(child: SvgPicture.asset(AppImages.updateDialogVector)),
              const SizedBox(height: 24),
              Text(
                context.localize(NavigatorLocaleKeys.update_app),
                textAlign: TextAlign.center,
                style: context.textTheme.displaySmall,
              ),
              const SizedBox(height: 5),
              Text(
                isRequired
                    ? context.localize(NavigatorLocaleKeys.update_app_subtitle)
                    : context.localize(NavigatorLocaleKeys.update_app_subtitle_2),
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.textTheme.titleSmall?.color,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (!isRequired) ...{
                    Expanded(
                      child: WButton(
                        height: 44,
                        rippleColor: AppColors.cyprusRipple30,
                        color: context.theme.scaffoldBackgroundColor,
                        text: context.localize(NavigatorLocaleKeys.skip),
                        textStyle: context.textTheme.bodyLarge,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(width: 10),
                  },
                  Expanded(
                    child: WButton(
                      height: 44,
                      text: context.localize(NavigatorLocaleKeys.update),
                      onTap: () {
                        if (Platform.isIOS) {
                          launchUrlString('https://apps.apple.com/ru/app/avto24/id6737540368',
                              mode: LaunchMode.externalApplication);
                        } else {
                          launchUrlString('https://play.google.com/store/apps/details?id=org.avto.avto24&hl=ru',
                              mode: LaunchMode.externalApplication);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
