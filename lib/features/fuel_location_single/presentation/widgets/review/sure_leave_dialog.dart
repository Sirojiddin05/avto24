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
      title: Text(LocaleKeys.are_you_sure.tr()
          // context.read<LocaleBloc>().state.localeEntity.areYouSure
          ),
      content: Text(LocaleKeys.not_save.tr()
          // "Введенная вами информация не будет сохранена"
          // context
          //   .read<LocaleBloc>()
          //   .state
          //   .localeEntity
          //   .yourChangesWillBeRemoved
          ),
      actions: [
        CupertinoDialogAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(LocaleKeys.no.tr()
              // context.read<LocaleBloc>().state.localeEntity.no
              ),
        ),
        CupertinoDialogAction(
          onPressed: onTapYes,
          isDestructiveAction: true,
          child: Text(LocaleKeys.yes.tr()
              // context.read<LocaleBloc>().state.localeEntity.yes
              ),
        ),
      ],
    );
  }
}
