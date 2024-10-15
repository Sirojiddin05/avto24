import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:i_watt_app/core/config/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final EdgeInsets contentPadding;
  final Widget? prefix;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffix;
  final double prefixMaxWidth;
  final double suffixMaxWidth;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final String? hintText;
  final bool hasError;
  final bool isObscure;
  final InputDecoration? inputDecoration;
  final TextInputType? keyboardType;
  final String title;
  final double? height;
  final int? maxLines;
  final int? maxLength;
  final bool autoFocus;
  final FocusNode? focusNode;
  final TextAlignVertical? textAlignVertical;
  final bool? expands;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final bool showCount;
  final TextInputAction? textInputAction;
  final Color fillColor;
  final Color cursorColor;
  final Color focusColor;
  final Color enabledBorder;
  final bool readOnly;
  final String? Function(String?)? validator;
  final bool hasSuffixIcon;
  final String? counterText;
  final TextStyle? titleStyle;
  final double borderRadius;
  final int minLines;
  final TextCapitalization? textCapitalization;
  final EditableTextContextMenuBuilder? contextMenuBuilder;

  const CustomTextField({
    this.autoFocus = false,
    this.hasSuffixIcon = false,
    this.showCount = false,
    this.readOnly = false,
    this.focusNode,
    this.textInputAction,
    this.maxLengthEnforcement,
    this.validator,
    this.counterText = '',
    required this.controller,
    required this.onChanged,
    this.prefix,
    this.title = '',
    this.borderRadius = 10,
    this.contentPadding = const EdgeInsets.all(12),
    this.inputFormatters,
    this.suffix,
    this.prefixMaxWidth = 40,
    this.suffixMaxWidth = 40,
    this.hintStyle,
    this.hintText,
    this.style,
    this.isObscure = false,
    this.hasError = false,
    this.inputDecoration,
    this.keyboardType,
    this.height,
    this.maxLines,
    this.maxLength,
    this.textAlignVertical,
    this.expands,
    this.fillColor = AppColors.scaffoldBackground,
    this.cursorColor = AppColors.tangaroa,
    this.focusColor = AppColors.dodgerBlue1,
    this.enabledBorder = AppColors.scaffoldBackground,
    this.titleStyle,
    this.minLines = 1,
    this.textCapitalization,
    this.contextMenuBuilder,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title.isNotEmpty) ...[
          Text(title,
              style: titleStyle ?? Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
        ],
        SizedBox(
          height: height,
          child: TextFormField(
            textCapitalization: textCapitalization ?? TextCapitalization.none,
            minLines: minLines,
            autocorrect: true,
            contextMenuBuilder: contextMenuBuilder,
            readOnly: readOnly,
            expands: expands ?? false,
            maxLengthEnforcement: maxLengthEnforcement,
            textAlignVertical: textAlignVertical,
            focusNode: focusNode,
            autofocus: autoFocus,
            controller: controller,
            onChanged: onChanged,
            validator: validator,
            textInputAction: textInputAction,
            style: style ??
                Theme.of(context).textTheme.labelLarge!.copyWith(fontSize: 14),
            inputFormatters: inputFormatters,
            obscureText: isObscure,
            keyboardType: keyboardType,
            maxLength: maxLength,
            maxLines: isObscure ? 1 : maxLines,
            cursorWidth: 1,
            cursorHeight: 20,
            cursorColor: cursorColor,
            decoration: inputDecoration ??
                InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: const BorderSide(color: AppColors.dodgerBlue1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: BorderSide(
                      color: hasError ? Colors.red : AppColors.dodgerBlue1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: BorderSide(
                        color: hasError ? AppColors.dodgerBlue1 : focusColor),
                  ),
                  hintText: hintText,
                  hintStyle: hintStyle ??
                      Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: AppColors.secondaryText),
                  contentPadding: contentPadding,
                  suffixIconConstraints:
                      BoxConstraints(maxWidth: suffixMaxWidth),
                  suffixIcon: hasSuffixIcon
                      ? const SizedBox()
                      : Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: suffix,
                        ),
                  fillColor:
                      hasError ? AppColors.negativeButton : AppColors.solitude2,
                  filled: true,
                  prefixIconConstraints:
                      BoxConstraints(maxWidth: prefixMaxWidth),
                  prefixIcon: prefix,
                  counterText: counterText,
                ),
          ),
        ),
      ],
    );
  }
}
