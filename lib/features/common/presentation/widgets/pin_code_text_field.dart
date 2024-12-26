import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class WPinCodeTextField extends StatefulWidget {
  final bool hasError;
  final TextEditingController pinCodeController;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  const WPinCodeTextField({
    super.key,
    required this.hasError,
    required this.pinCodeController,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  State<WPinCodeTextField> createState() => _WPinCodeTextFieldState();
}

class _WPinCodeTextFieldState extends State<WPinCodeTextField> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      final text = await Clipboard.getData(Clipboard.kTextPlain);
      final cleanedText = text?.text?.replaceAll(RegExp(r'\D'), '');
      if (cleanedText != null && cleanedText.length == 6 && cleanedText != widget.pinCodeController.text) {
        widget.pinCodeController.text = '';
        widget.pinCodeController.text = cleanedText ?? '';
      }
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      length: 6,
      appContext: context,
      onChanged: widget.onChanged,
      controller: widget.pinCodeController,
      focusNode: widget.focusNode,
      showCursor: true,
      cursorWidth: 1,
      cursorColor: context.colorScheme.primary,
      separatorBuilder: (context, index) => const SizedBox(width: 10),
      animationDuration: AppConstants.animationDuration,
      animationType: AnimationType.fade,
      enableActiveFill: true,
      enablePinAutofill: true,
      textStyle: context.textTheme.displayLarge!.copyWith(fontWeight: FontWeight.w600),
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      pinTheme: PinTheme(
        borderWidth: 0,
        disabledColor: AppColors.geyser.withOpacity(0.4),
        inactiveFillColor: widget.hasError ? context.colorScheme.error.withOpacity(.12) : AppColors.solitude,
        activeFillColor: widget.hasError ? context.colorScheme.error.withOpacity(.12) : AppColors.solitude,
        activeColor: widget.hasError ? context.colorScheme.error : Colors.transparent,
        inactiveColor: widget.hasError ? context.colorScheme.error : Colors.transparent,
        selectedColor: widget.hasError ? context.colorScheme.error : context.colorScheme.primary,
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(8),
        selectedFillColor: context.colorScheme.surface,
        fieldHeight: 50,
        fieldWidth: 50,
        errorBorderColor: context.colorScheme.error,
      ),
      autoDismissKeyboard: false,
      dialogConfig: DialogConfig(platform: PinCodePlatform.iOS),
      beforeTextPaste: (text) => false,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
