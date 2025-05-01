import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';

class NotAvailableBadge extends StatelessWidget {
  const NotAvailableBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 2),
      padding: EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.amaranth.withValues(alpha: .12),
      ),
      child: Text(
        context.localize(NavigatorLocaleKeys.not_available),
        style: context.textTheme.titleMedium?.copyWith(fontSize: 12, color: AppColors.amaranth),
      ),
    );
  }
}
