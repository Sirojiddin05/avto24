import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:i_watt_app/features/common/presentation/widgets/default_text_field.dart';
import 'package:i_watt_app/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class ChangePriceBottomSheet extends StatelessWidget {
  final String title;
  final TextEditingController fuelController;
  final ValueChanged<String> onValueChanged;
  const ChangePriceBottomSheet({
    super.key,
    required this.title,
    required this.fuelController,
    required this.onValueChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PresentSheetHeader(
            isTitleCentered: false,
            title: title,
            titleFotSize: 18,
            paddingOfCloseIcon: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            onCloseTap: () {
              Navigator.pop(context);
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: DefaultTextField(
              autoFocus: true,
              keyboardType: TextInputType.number,
              hintText: LocaleKeys.input_price.tr(),
              controller: fuelController,
              onChanged: onValueChanged,
            ),
          ),
          const SizedBox(height: 16),
          WButton(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            onTap: () {
              Navigator.pop(context);
            },
            text: LocaleKeys.save.tr(),
          ),
          SizedBox(height: 22 + MediaQuery.of(context).viewInsets.bottom),
        ],
      ),
    );
  }
}
