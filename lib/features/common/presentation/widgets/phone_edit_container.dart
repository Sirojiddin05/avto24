import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/phone_representer.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';

class PhoneEditContainer extends StatelessWidget {
  final String phone;
  final String? phoneWithCountryCode;
  final VoidCallback? onTap;
  final bool hasEdit;
  final EdgeInsets margin;

  const PhoneEditContainer(
      {super.key,
      required this.phone,
      this.onTap,
      required this.hasEdit,
      this.margin = EdgeInsets.zero,
      this.phoneWithCountryCode});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: WCustomTappableButton(
        onTap: onTap ?? () => Navigator.pop(context),
        rippleColor: context.theme.splashColor,
        borderRadius: BorderRadius.circular(6),
        child: PhoneRepresenter(phone: phoneWithCountryCode ?? "+998 $phone", hasEdit: hasEdit),
      ),
    );
  }
}
