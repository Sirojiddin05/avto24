import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class FilterCountBadge extends StatelessWidget {
  final int count;
  final Color color;
  const FilterCountBadge({
    super.key,
    required this.count,
    this.color = AppColors.dodgerBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Text(
        '$count',
        style: context.theme.textTheme.labelLarge,
      ),
    );
  }
}
