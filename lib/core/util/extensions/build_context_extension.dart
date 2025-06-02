import 'package:avto_24_navigator_package/core/config/app_theme/theme_extensions/themed_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_theme/theme_extensions/themed_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/pop_up_container.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

extension BuildContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => Theme.of(this).textTheme;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  EdgeInsets get padding => MediaQuery.paddingOf(this);

  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  Size get sizeOf => MediaQuery.sizeOf(this);

  Brightness get brightness => theme.brightness;

  AppBarTheme get appBarTheme => theme.appBarTheme;

  BottomNavigationBarThemeData get bottomNavigationBarTheme => theme.bottomNavigationBarTheme;

  ThemedIcons get themedIcons => theme.extension<ThemedIcons>()!;

  ThemedColors get themedColors => theme.extension<ThemedColors>()!;

  String localize(String key) => watch<LanguageBloc>().state.language[key] ?? key;


  Future<void> showPopUp(
    BuildContext context,
    PopUpStatus status, {
    required String message,
    Widget? child,
  }) async {
    AnimationController? controller;
    showTopSnackBar(
      Overlay.of(this),
      child ??
          PopUpContainer(
            status: status,
            message: message,
            onCancel: () {
              if (controller != null) controller!.reverse();
            },
          ),
      displayDuration: const Duration(seconds: 3),
      dismissType: DismissType.onSwipe,
      curve: Curves.decelerate,
      reverseCurve: Curves.linear,
      onAnimationControllerInit: (ctrl) => controller = ctrl,
      animationDuration: const Duration(milliseconds: 400),
      reverseAnimationDuration: const Duration(milliseconds: 200),
    );
  }

  String watchLocalize(
      String key, [
        List<String> params = const [],
      ]) {
    final localized = watch<LanguageBloc>().state.language[key] ?? key.replaceAll("_", " ");

    if (params.isEmpty) {
      return localized;
    }

    String result = localized;
    for (int i = 0; i < params.length; i++) {
      result = result.replaceAll('{${i + 1}}', params[i]);
    }
    return result;
  }

  String readLocalize(
      String key, [
        List<String> params = const [],
      ]) {
    final localized = read<LanguageBloc>().state.language[key] ?? key.replaceAll("_", " ");
    if (params.isEmpty) {
      return localized;
    }

    String result = localized;
    for (int i = 0; i < params.length; i++) {
      result = result.replaceAll('{${i + 1}}', params[i]);
    }
    return result;
  }
}
