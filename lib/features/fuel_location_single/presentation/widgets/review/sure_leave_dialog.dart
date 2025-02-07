import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class SureLeaveDialog extends StatelessWidget {
  const SureLeaveDialog({super.key, required this.onTapYes});

  final Function() onTapYes;

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(context.localize(NavigatorLocaleKeys.are_you_sure)),
      content: Text(context.localize(NavigatorLocaleKeys.not_save)),
      actions: [
        CupertinoDialogAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(context.localize(NavigatorLocaleKeys.no)),
        ),
        CupertinoDialogAction(
          onPressed: onTapYes,
          isDestructiveAction: true,
          child: Text(context.localize(NavigatorLocaleKeys.yes)),
        ),
      ],
    );
  }
}
