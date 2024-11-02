import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/business_bottom_sheet.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class LastActivityStation extends StatelessWidget {
  final String lastOpenAt;
  final String lastOpenInfoSource;

  const LastActivityStation({
    required this.lastOpenAt,
    required this.lastOpenInfoSource,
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
                  AppIcons.clock,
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
                      LocaleKeys.last_open_at.tr(),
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
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.limeGreen.withOpacity(.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SvgPicture.asset(
                            width: 24,
                            height: 24,
                            AppIcons.info,
                            color: AppColors.greenIcon,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lastOpenInfoSource,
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
                  ),
                )
              ],
            )
          }
        ],
      ));
}
