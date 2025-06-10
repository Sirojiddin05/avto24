import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LastActivityStation extends StatelessWidget {
  final String lastOpenAt;
  final String lastOpenInfoSource;
  final bool warningAboutZapravkaInfo;

  const LastActivityStation({
    required this.lastOpenAt,
    required this.lastOpenInfoSource,
    required this.warningAboutZapravkaInfo,
    super.key,
    r,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppColors.componentShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.solitude,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SvgPicture.asset(
                    width: 24,
                    height: 24,
                    AppConstants.icons.clock,
                    package: AppConstants.packageImage,
                    color: AppColors.raven,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('HH:mm - dd.MM.yyyy').format(DateTime.tryParse(lastOpenAt) ?? DateTime.now()),
                        style: context.textTheme.headlineLarge,
                      ),
                      Text(
                        context.localize(NavigatorLocaleKeys.last_open_at),
                        style: context.textTheme.labelMedium!.copyWith(
                          color: AppColors.tangaroa,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (lastOpenInfoSource.isNotEmpty) ...{
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _InfoCard(text: lastOpenInfoSource),
                  ),
                ],
              ),
            },
            if (!warningAboutZapravkaInfo) ...{
              const SizedBox(height: 8),
              _InfoCard(
                color: AppColors.sun,
                text: context.localize(NavigatorLocaleKeys.auto24_info_app),
              ),
            }
          ],
        ),
      );
}

class _InfoCard extends StatelessWidget {
  final String text;
  Color? color;

  _InfoCard({super.key, required this.text, this.color});

  @override
  Widget build(BuildContext context) {
    color ??= AppColors.limeGreen;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: (color!).withOpacity(.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: SvgPicture.asset(
              width: 24,
              height: 24,
              AppConstants.icons.info,
              package: AppConstants.packageImage,
              colorFilter: ColorFilter.mode(color!, BlendMode.srcIn),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: context.textTheme.labelMedium!.copyWith(
                color: AppColors.tangaroa,
              ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
    );
  }
}
