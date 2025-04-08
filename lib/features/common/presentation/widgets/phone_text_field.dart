import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/text_formatters/custom_phone_formatter.dart';
import 'package:avto_24_navigator_package/core/util/text_formatters/formatter.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PhoneTextField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final bool hasError;
  final FocusNode? focusNode;

  const PhoneTextField({
    super.key,
    required this.controller,
    required this.onSubmitted,
    required this.onChanged,
    required this.hasError,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTextField(
      maxLines: 1,
      prefixMaxWidth: 80,
      hintText: '00 000 00 00',
      title: context.localize(NavigatorLocaleKeys.your_phone_number),
      titleStyle: context.textTheme.headlineSmall?.copyWith(color: AppColors.eastBay),
      controller: controller,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      keyboardType: TextInputType.phone,
      focusNode: focusNode,
      hasError: hasError,
      hintStyle: context.textTheme.headlineSmall?.copyWith(fontSize: 20, color: AppColors.zircon),
      style: context.textTheme.headlineSmall?.copyWith(fontSize: 20),
      // contentPadding: EdgeInsets.only(bottom: 20),
      inputFormatters: [
        const CustomPhoneFormatter(),
        Formatters.phoneFormatter,
      ],
      prefixIcon: Padding(
        padding: const EdgeInsets.only(right: 6, bottom: 0, left: 12),
        child: Text(
          '+998',
          style: context.textTheme.headlineSmall?.copyWith(fontSize: 20),
        ),
      ),
    );
  }
}
