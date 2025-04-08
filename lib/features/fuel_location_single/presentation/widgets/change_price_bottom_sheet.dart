import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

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
    return AssetBundleWrapper(
      child: SafeArea(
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
              isDisabled: widget.fuelController.text == widget.initialValue,
              onTap: () {
                Navigator.pop(context);
                widget.onValueChanged(widget.fuelController.text);
              },
              text: context.localize(NavigatorLocaleKeys.save),
            ),
            SizedBox(height: 22 + MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }
}
