import 'dart:io';

import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/no_auth_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future showCustomAdaptiveDialog(
  BuildContext context, {
  required String title,
  bool hasCancel = true,
  TextStyle? titleStyle,
  String? description,
  TextStyle? descriptionStyle,
  String? cancelText,
  TextStyle? cancelStyle,
  String confirmText = 'Confirm',
  TextStyle? confirmStyle,
  Function()? onCancel,
  required Function() onConfirm,
}) async {
  return await showAdaptiveDialog(
    context: context,
    builder: (ctx) => BlocProvider.value(
      value: context.read<LanguageBloc>(),
      child: Theme(
        data: context.theme,
        child: CustomAdaptiveDialog(
          title: title,
          titleStyle: titleStyle,
          description: description,
          descriptionStyle: descriptionStyle,
          cancelText: cancelText,
          cancelStyle: cancelStyle,
          confirmText: confirmText,
          confirmStyle: confirmStyle,
          onConfirm: onConfirm,
          onCancel: onCancel,
          hasCancel: hasCancel,
        ),
      ),
    ),
  );
}

Future showLoginSheet(
  BuildContext context, {
  required Function() onConfirm,
}) async {
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
        BlocProvider.value(value: context.read<LanguageBloc>())
      ],
      child: NoAuthSheet(context, onConfirm: onConfirm),
    ),
  );
}

class CustomAdaptiveDialog extends StatelessWidget {
  final String title;
  final bool hasCancel;
  final TextStyle? titleStyle;
  final String? description;
  final TextStyle? descriptionStyle;
  final String? cancelText;
  final TextStyle? cancelStyle;
  final String confirmText;
  final TextStyle? confirmStyle;
  final Function()? onCancel;
  final Function() onConfirm;

  const CustomAdaptiveDialog({
    super.key,
    required this.title,
    required this.hasCancel,
    this.titleStyle,
    required this.description,
    required this.cancelText,
    required this.confirmText,
    this.descriptionStyle,
    this.cancelStyle,
    this.confirmStyle,
    this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoAlertDialog(
        title: Text(
          title,
          style: titleStyle?.copyWith(letterSpacing: 0) ??
              context.textTheme.headlineLarge?.copyWith(
                fontSize: 17,
                letterSpacing: 0,
              ),
        ),
        content: description == null
            ? null
            : Text(
                description!,
                style: descriptionStyle?.copyWith(letterSpacing: 0) ??
                    context.textTheme.titleLarge?.copyWith(
                      fontSize: 13,
                      letterSpacing: 0,
                    ),
              ),
        actions: [
          if (hasCancel) ...{
            CupertinoDialogAction(
              onPressed: onCancel ?? () => Navigator.pop(context),
              textStyle: cancelStyle?.copyWith(
                    letterSpacing: 0,
                  ) ??
                  context.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.dodgerBlue,
                    letterSpacing: 0,
                  ),
              child: Text(
                cancelText ?? context.localize(NavigatorLocaleKeys.cancel),
                style: cancelStyle?.copyWith(
                      letterSpacing: 0,
                    ) ??
                    context.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColors.dodgerBlue,
                      letterSpacing: 0,
                    ),
              ),
            ),
          },
          CupertinoDialogAction(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            textStyle: confirmStyle?.copyWith(
                  letterSpacing: 0,
                ) ??
                context.textTheme.headlineLarge?.copyWith(
                  color: AppColors.dodgerBlue,
                  letterSpacing: 0,
                ),
            child: Text(
              confirmText,
              style: confirmStyle?.copyWith(
                    letterSpacing: 0,
                  ) ??
                  context.textTheme.headlineLarge?.copyWith(
                    color: AppColors.dodgerBlue,
                    letterSpacing: 0,
                  ),
            ),
          ),
        ],
      );
    }
    return AlertDialog(
      title: Text(
        title,
        style: titleStyle ??
            context.textTheme.headlineLarge?.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.w400,
            ),
      ),
      content: description == null
          ? const SizedBox()
          : Text(
              description!,
              style: descriptionStyle ??
                  context.textTheme.headlineLarge?.copyWith(
                    fontSize: 14,
                    color: const Color(0xff49454F),
                    fontWeight: FontWeight.w400,
                  ),
            ),
      actions: [
        Theme(
          data: ThemeData(useMaterial3: true),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (hasCancel) ...{
                MaterialButton(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  onPressed: onCancel ?? () => Navigator.pop(context),
                  child: Text(
                    cancelText ?? context.localize(NavigatorLocaleKeys.cancel),
                    style: cancelStyle ??
                        context.textTheme.headlineSmall?.copyWith(
                          color: context.textTheme.titleSmall?.color,
                        ),
                  ),
                ),
                const SizedBox(width: 8),
              },
              MaterialButton(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                onPressed: () {
                  Navigator.pop(context);
                  onConfirm();
                },
                child: Text(
                  confirmText,
                  style: confirmStyle ??
                      context.textTheme.headlineSmall?.copyWith(
                        color: context.theme.primaryColor,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
