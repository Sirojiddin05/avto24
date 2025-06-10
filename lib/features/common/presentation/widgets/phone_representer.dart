import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class PhoneRepresenter extends StatelessWidget {
  final String phone;
  final bool hasEdit;

  const PhoneRepresenter({
    super.key,
    required this.phone,
    this.hasEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
      decoration: BoxDecoration(
        color: AppColors.solitude,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            phone,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 12),
          ),
          const SizedBox(width: 4),
          if (hasEdit) ...{
            SvgPicture.asset(AppConstants.icons.pencil, package: AppConstants.packageImage),
          },
        ],
      ),
    );
  }
}
