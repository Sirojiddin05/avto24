import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/text_formatters/thousands_text_editing_formatters.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:flutter/material.dart';

class ChangePriceBottomSheet extends StatefulWidget {
  final String title;
  final String initialValue;
  final TextEditingController fuelController;
  final ValueChanged<String> onValueChanged;

  const ChangePriceBottomSheet({
    super.key,
    required this.title,
    required this.initialValue,
    required this.fuelController,
    required this.onValueChanged,
  });

  @override
  State<ChangePriceBottomSheet> createState() => _ChangePriceBottomSheetState();
}

class _ChangePriceBottomSheetState extends State<ChangePriceBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PresentSheetHeader(
            isTitleCentered: false,
            title: widget.title,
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
              hintText: context.localize(NavigatorLocaleKeys.input_price),
              controller: widget.fuelController,
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),
          const SizedBox(height: 16),
          WButton(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            onTap: () {
              Navigator.pop(context);
              widget.onValueChanged(widget.fuelController.text);
            },
            text: context.localize(NavigatorLocaleKeys.save),
          ),
          SizedBox(height: 22 + context.viewInsets.bottom),
        ],
      ),
    );
  }
}
