import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';

class LocationCardDataRow extends StatelessWidget {
  final String icon;
  final String value;
  final String package;

  const LocationCardDataRow({
    super.key,
    required this.icon,
    required this.value,
    required this.package,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            package: package,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(AppColors.jungleMist, BlendMode.srcIn),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              value,
              style: context.textTheme.titleMedium?.copyWith(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
