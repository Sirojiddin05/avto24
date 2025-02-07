import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class LocationStatusBadge extends StatelessWidget {
  final bool isOpen;

  const LocationStatusBadge({super.key, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
      decoration: BoxDecoration(
        color: isOpen ? AppColors.limeGreen : AppColors.amaranth,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        context.localize(isOpen ? NavigatorLocaleKeys.open : NavigatorLocaleKeys.closed),
        style: context.textTheme.labelLarge,
      ),
    );
  }
}
