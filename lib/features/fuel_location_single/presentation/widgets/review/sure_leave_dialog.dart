import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/cupertino.dart';

class SureLeaveDialog extends StatelessWidget {
  const SureLeaveDialog({super.key, required this.onTapYes});

  final Function() onTapYes;

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(context.readLocalize(NavigatorLocaleKeys.are_you_sure)),
      content: Text(context.readLocalize(NavigatorLocaleKeys.not_save)),
      actions: [
        CupertinoDialogAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(context.readLocalize(NavigatorLocaleKeys.no)),
        ),
        CupertinoDialogAction(
          onPressed: onTapYes,
          isDestructiveAction: true,
          child: Text(context.readLocalize(NavigatorLocaleKeys.yes)),
        ),
      ],
    );
  }
}
