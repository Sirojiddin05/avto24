import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DeleteAccountButton extends StatelessWidget {
  final VoidCallback onDelete;

  const DeleteAccountButton({super.key, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      //TODO adaptivedialog
      onTap: onDelete,
      borderRadius: BorderRadius.circular(22),
      rippleColor: AppColors.amaranth.withAlpha(30),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppConstants.icons.trash, package: AppConstants.packageImage),
            const SizedBox(width: 4),
            Text(
              context.localize(NavigatorLocaleKeys.delete_account),
              style: context.textTheme.bodySmall?.copyWith(color: AppColors.amaranth),
            ),
          ],
        ),
      ),
    );
  }
}
