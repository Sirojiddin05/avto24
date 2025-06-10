import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charging_process_card_wrapper.dart';

class ChargingInfoCard extends StatelessWidget {
  final String label;
  final String value;
  final String icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final TextStyle? valueTextStyle;
  final String package;

  const ChargingInfoCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
    this.valueTextStyle,
    required this.package,
  });

  @override
  Widget build(BuildContext context) {
    return ChargingProcessCardWrapper(
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.textTheme.titleLarge!.copyWith(fontSize: 12, color: AppColors.taxBreak),
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              SvgPicture.asset(icon, package: package, color: iconColor, width: 16, height: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  getValue(),
                  style: valueTextStyle ??
                      context.textTheme.headlineSmall!.copyWith(color: context.themedColors.cyprusToWhite),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String getValue() {
    final v = value.replaceAll(' kWh', '');
    if (v.contains('-1') || v.contains('-1.0')) {
      return '-';
    }
    return value;
  }
}
