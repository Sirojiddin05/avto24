import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SureLeaveDialog extends StatelessWidget {
  const SureLeaveDialog({super.key, required this.onTapYes});

  final Function() onTapYes;

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text("Вы уверены, что хотите выйти?"
          // context.read<LocaleBloc>().state.localeEntity.areYouSure
          ),
      content: Text("Введенная вами информация не будет сохранена"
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
          child: Text("Нет"
              // context.read<LocaleBloc>().state.localeEntity.no
              ),
        ),
        CupertinoDialogAction(
          onPressed: onTapYes,
          isDestructiveAction: true,
          child: Text("Да"
              // context.read<LocaleBloc>().state.localeEntity.yes
              ),
        ),
      ],
    );
  }
}
