import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class ResendOtpText extends StatelessWidget {
  const ResendOtpText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      context.localize(NavigatorLocaleKeys.send_code_again_after),
      style: context.textTheme.titleSmall?.copyWith(fontSize: 13),
    );
  }
}
