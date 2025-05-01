import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_radio.dart';
import 'package:flutter/material.dart';

class SelectableRowItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool isSelected;
  final List<(String label, bool notAvailable)> types;
  const SelectableRowItem({
    super.key,
    required this.onTap,
    required this.title,
    required this.isSelected,
    required this.types,
  });

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      rippleColor: AppColors.solitude.withAlpha(90),
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            WRadio(
              onChanged: (value) => onTap(),
              value: true,
              groupValue: isSelected,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(width: 8),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.end,
              spacing: 4,
              runSpacing: 4,
              children: List.generate(
                types.length,
                (index) => Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: AppColors.solitude,
                  ),
                  child: Text(
                    types[index].$1,
                    style: context.textTheme.headlineSmall?.copyWith(color: AppColors.tangaroa),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
