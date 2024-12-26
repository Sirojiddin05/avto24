import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class RemoveCreditCardButton extends StatelessWidget {
  final VoidCallback onRemove;
  final bool isDisabled;
  final bool isLoading;
  final VoidCallback onCancel;

  const RemoveCreditCardButton(
      {super.key, required this.onRemove, required this.isDisabled, required this.isLoading, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Expanded(
            child: WButton(
              color: AppColors.solitude,
              textColor: AppColors.cyprus,
              text: LocaleKeys.cancel.tr(),
              rippleColor: AppColors.cyprus.withAlpha(30),
              onTap: onCancel,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: WButton(
              color: AppColors.amaranth,
              isDisabled: isDisabled,
              isLoading: isLoading,
              disabledTextColor: AppColors.white,
              disabledColor: AppColors.amaranth.withOpacity(.5),
              text: LocaleKeys.remove.tr(),
              onTap: () {
                showCustomAdaptiveDialog(
                  context,
                  title: LocaleKeys.you_sure_you_want_to_delete_card.tr(),
                  cancelStyle: context.textTheme.headlineLarge?.copyWith(
                    color: AppColors.dodgerBlue,
                  ),
                  confirmText: LocaleKeys.remove.tr(),
                  confirmStyle: context.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.amaranth,
                  ),
                  onConfirm: () {
                    onRemove();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
