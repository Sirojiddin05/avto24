import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:avto_24_navigator_package/core/util/enums/static_pages_enum.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/static_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

extension StringToDouble on String {
  double toDouble() => double.tryParse(this) ?? 0;

  String convertDateFormat() {
    final inputFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
    final outputFormat = DateFormat('dd MMMM, HH:mm');
    final dateTime = inputFormat.parse(this);
    final russianMonthNames = <String>[
      'Январ',
      'Феврал',
      'Март',
      'Апрел',
      'Май',
      'Июн',
      'Июл',
      'Август',
      'Сентябр',
      'Октябр',
      'Ноябр',
      'Декабр'
    ];
    final monthName = russianMonthNames[dateTime.month - 1];
    final formattedDateTime = outputFormat.format(dateTime);
    final russianFormattedDateTime =
        formattedDateTime.replaceAll(outputFormat.dateSymbols.MONTHS[dateTime.month - 1], monthName);

    return russianFormattedDateTime;
  }
}

extension Rating on num {
  String fullRating() {
    switch (toDouble()) {
      case >= 5:
        return AppConstants.icons.fiveFull;
      case > 4:
        return AppConstants.icons.fiveFull;
      case > 3:
        return AppConstants.icons.fourFull;
      case > 2:
        return AppConstants.icons.threeFull;
      case > 1:
        return AppConstants.icons.twoFull;
      case > 0:
        return AppConstants.icons.oneFull;
      default:
        return AppConstants.icons.empty;
    }
  }
}

extension NumberToInt on num {
  String toNumberFormat() {
    final format = NumberFormat('#,###');
    return format.format(this).replaceAll(RegExp(r','), ' ');
  }
}

extension LatinToCyrillic on String {
  String convertToCyrillic() {
    Map<String, String> priors = {
      "o'": "ў",
      "oʻ": "ў",
      "g'": "ғ",
      "gʻ": "ғ",
      "e'": "эъ",
      "eʻ": "эъ",
      "a'": "аъ",
      "aʻ": "аъ",
      "O'": "Ў",
      "Oʻ": "Ў",
      "G'": "Ғ",
      "E'": "Эъ",
      "A'": "Аъ",
      "G‘": 'Ғ',
      'Ye': 'Е',
      'Yo': 'Ё',
      "O‘": 'Ў',
      'Sh': 'Ш',
      'Ts': 'Ц',
      'Ch': 'Ч',
      'Yu': 'Ю',
      'Ya': 'Я',
      "g‘": 'ғ',
      'ye': 'е',
      'yo': 'ё',
      "o‘": 'ў',
      'sh': 'ш',
      'ts': 'ц',
      'ch': 'ч',
      "‘": 'ъ',
      'yu': 'ю',
      'ya': 'я',
    };
    Map<String, String> secondaries = {
      'A': 'А',
      'B': 'Б',
      'V': 'В',
      'G': 'Г',
      'D': 'Д',
      'J': 'Ж',
      'Z': 'З',
      'I': 'И',
      'Y': 'Й',
      'K': 'К',
      'Q': 'Қ',
      'L': 'Л',
      'M': 'М',
      'N': 'Н',
      'O': 'О',
      'P': 'П',
      'R': 'Р',
      'S': 'С',
      'T': 'Т',
      'U': 'У',
      'F': 'Ф',
      'X': 'Х',
      'H': 'Ҳ',
      'E': 'Э',
      'a': 'а',
      'b': 'б',
      'v': 'в',
      'g': 'г',
      'd': 'д',
      'j': 'ж',
      'z': 'з',
      'i': 'и',
      'y': 'й',
      'k': 'к',
      'q': 'қ',
      'l': 'л',
      'm': 'м',
      'n': 'н',
      'o': 'о',
      'p': 'п',
      'r': 'р',
      's': 'с',
      't': 'т',
      'u': 'у',
      'f': 'ф',
      'x': 'х',
      'h': 'ҳ',
      ' e': ' э',
    };
    var converted = this;
    for (var i = 0; i < priors.length; i++) {
      converted = converted.replaceAll(RegExp(priors.keys.elementAt(i)), priors.values.elementAt(i));
    }
    for (var i = 0; i < secondaries.length; i++) {
      converted = converted.replaceAll(RegExp(secondaries.keys.elementAt(i)), secondaries.values.elementAt(i));
    }
    return converted;
  }
}

extension BuildContextExtensions on BuildContext {
  // ThemeData get theme => Theme.of(this);

  // TextTheme get textTheme => Theme.of(this).textTheme;

  // ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // EdgeInsets get padding => MediaQuery.paddingOf(this);

  // Size get sizeOf => MediaQuery.sizeOf(this);

  Future<void> openStaticPage({required String title, required StaticPagesEnum page}) async {
    await showCupertinoModalBottomSheet(
      context: this,
      enableDrag: true,
      isDismissible: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      builder: (__) => BlocProvider.value(
        value: read<LanguageBloc>(),
        child: Theme(data: theme, child: StaticPage(title: title, page: page)),
      ),
    ).whenComplete(() {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
      );
    });
  }
}

extension WidgetBorder on Widget {
  Widget showBorder({Color color = Colors.red}) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: color)),
      child: this,
    );
  }
}
