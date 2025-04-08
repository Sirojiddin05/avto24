import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class ChargingPaymentCheck extends StatefulWidget {
  final Widget body;

  const ChargingPaymentCheck({super.key, required this.body});

  @override
  State<ChargingPaymentCheck> createState() => _ChargingPaymentCheckState();
}

class _ChargingPaymentCheckState extends State<ChargingPaymentCheck> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.theme.scaffoldBackgroundColor,
      child: Column(
        children: [
          PresentSheetHeader(
            title: context.localize(NavigatorLocaleKeys.cheque),
            titleFotSize: 18,
            hasCloseIcon: true,
            paddingOfCloseIcon: const EdgeInsets.all(16),
          ),
          Divider(color: context.theme.dividerColor, thickness: 1, height: 1),
          Expanded(
            child: widget.body,
          ),
          WButton(
            text: context.localize(NavigatorLocaleKeys.to_back),
            margin: EdgeInsets.fromLTRB(16, 8, 16, context.padding.bottom + 4),
            onTap: () => Navigator.of(context).pop(),
          )
        ],
      ),
    );
  }
}
