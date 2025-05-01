import 'dart:async';
import 'dart:ui' as ui;

import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/enums/app_theme.dart';
import 'package:avto_24_navigator_package/core/util/enums/car_number_type.dart';
import 'package:avto_24_navigator_package/core/util/enums/gasoline_types_enum.dart';
import 'package:avto_24_navigator_package/core/util/enums/location_permission_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/your_reports_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/charge_location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_list_entity.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart' as intl;
import 'package:package_info_plus/package_info_plus.dart';

class MyFunctions {
  const MyFunctions._();

  static bool isAllowedToVoteFunc(String untilTime) {
    if (untilTime.isEmpty) {
      return true;
    }
    final allowedToVoteTime = DateTime.tryParse(untilTime);
    if (allowedToVoteTime == null) {
      return true;
    }
    final now = DateTime.now();
    return now.compareTo(allowedToVoteTime) >= 0;
  }

  static List<Map<String, FuelEntity>> getFuelList(FuelListEntity fuelList) {
    final list = <Map<String, FuelEntity>>[];
    if (fuelList.petrol.price != -1) {
      list.add({'petrol': fuelList.petrol});
    }
    if (fuelList.methane.price != -1) {
      list.add({'methane': fuelList.methane});
    }
    if (fuelList.propane.price != -1) {
      list.add({'propane': fuelList.propane});
    }
    if (fuelList.diesel.price != -1) {
      list.add({'diesel': fuelList.diesel});
    }
    return list;
  }

  static String getFuelPinKey(List<Map<String, FuelEntity>> fuels, bool isOpen) {
    if (fuels.isEmpty) {
      return '';
    }
    final StringBuffer buffer = StringBuffer();
    final fuelKey = fuels.first.keys.first;
    final fuelValue = fuels.first[fuelKey];
    buffer.write(fuelKey);
    buffer.write(fuelValue!.price);
    if (isOpen) {
      buffer.write('open');
    }
    if (fuels.first[fuelKey]!.discount) {
      buffer.write('discount');
    }
    return buffer.toString();
  }

  static String getChargerPinKey(ChargeLocationEntity location) {
    return location.connectorsStatus.join(',');
  }

  static String fuelType(String type) {
    String fuelType = PetrolTypes.getTitleFromKey(type);
    if (fuelType.isNotEmpty) {
      return fuelType;
    }
    return OtherFuelTypes.getTitleFromKey(type).tr();
  }

  String fuelIcon(String type, bool isActive) {
    String icon = OtherFuelTypes.getIcon(type, isActive);
    if (icon.isNotEmpty) {
      return icon;
    }
    icon = PetrolTypes.getIcon(isActive);
    return icon;
  }

  static String getDistanceValue() {
    // final distance = dist.toStringAsFixed(1);
    // return context.watch<LanguageBloc>().getHasDynamicValueText(NavigatorLocaleKeys.km, [distance]);
    // return '$distance ${LocaleKeys.km.tr()}';
    return NavigatorLocaleKeys.km;
  }

  static SvgPicture getProTickIcon(int type) {
    if (type == 5) {
      return SvgPicture.asset(AppIcons.proTickGrey, width: 20, height: 20);
    } else if (type == 1 || type == 4) {
      return SvgPicture.asset(AppIcons.proTickYellow, width: 20, height: 20);
    } else {
      return SvgPicture.asset(AppIcons.proTick, width: 20, height: 20);
    }
  }

  static String getDate(BuildContext context, {required String date}) {
    if (date.isNotEmpty) {
      int days = DateTime.now().difference(DateTime.parse(date)).inDays;
      int hours = DateTime.now().difference(DateTime.parse(date)).inHours;
      int minutes = DateTime.now().difference(DateTime.parse(date)).inMinutes;
      if (days < 4) {
        if (days > 365) {
          return context.watch<LanguageBloc>().getHasDynamicValueText(
            NavigatorLocaleKeys.year_ago,
            ["${(days / 365).truncate()}"],
          );
          // return "${(days / 365).truncate()} ${LocaleKeys.year_ago.tr()}";
          // "${(days / 365).truncate()} ${context.read<LocaleBloc>().state.localeEntity.year} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (days > 30) {
          return context.watch<LanguageBloc>().getHasDynamicValueText(
            NavigatorLocaleKeys.month_ago,
            ["${(days / 365).truncate()}"],
          );
          // return "${(days / 30).truncate()} ${LocaleKeys.month_ago.tr()}";
          // "${(days / 30).truncate()} ${context.read<LocaleBloc>().state.localeEntity.month} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (days != 0) {
          return context.watch<LanguageBloc>().getHasDynamicValueText(
            NavigatorLocaleKeys.day_ago,
            ["$days"],
          );
          // return "$days ${LocaleKeys.day_ago.tr()}";
          // "$days ${context.read<LocaleBloc>().state.localeEntity.day} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (hours != 0) {
          return context.watch<LanguageBloc>().getHasDynamicValueText(
            NavigatorLocaleKeys.hours_ago,
            ["$hours"],
          );
          // return "$hours ${LocaleKeys.hours_ago.tr()}";
          // "$hours ${context.read<LocaleBloc>().state.localeEntity.hour} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (days < 1) {
          return context.watch<LanguageBloc>().getHasDynamicValueText(
            NavigatorLocaleKeys.today,
            [(date.substring(11, 16))],
          );
          // return "${LocaleKeys.today.tr()} ${date.substring(11, 16)}";
          // "${context.read<LocaleBloc>().state.localeEntity.today} ${date.substring(11, 16)}";
        }
      } else {
        String formattedDate = intl.DateFormat('dd.MM.yyyy').format(DateTime.parse(date));
        return formattedDate;
      }
      if (minutes > 0) {
        return context.watch<LanguageBloc>().getHasDynamicValueText(
          NavigatorLocaleKeys.minutes_ago,
          ["$minutes"],
        );
        // return "$minutes ${LocaleKeys.minutes_ago.tr()}";
        // "$minutes ${context.read<LocaleBloc>().state.localeEntity.minute} ${context.read<LocaleBloc>().state.localeEntity.ago}";
      } else {
        return context.localize(NavigatorLocaleKeys.now);
        // return LocaleKeys.now.tr();
        // context.read<LocaleBloc>().state.localeEntity.now;
      }
    } else {
      return "";
    }
  }

  static String getNotificationCreatedTime(String locale, String createdAt) {
    if (locale == 'ro') {
      locale = 'uz';
    }
    if (locale == 'ka') {
      locale = 'uz';
    }
    final dateTime = DateTime.parse(createdAt).toLocal();
    Duration difference = DateTime.now().difference(dateTime);
    final years = difference.inDays ~/ 365;
    final days = difference.inDays;
    final hours = difference.inHours;
    final minutes = difference.inMinutes;
    if (years > 0) {
      return DateFormat(MyFunctions.getFullDatePattern(locale), locale).format(dateTime).toString();
    } else if (days > 7) {
      return DateFormat(MyFunctions.getFullDatePattern(locale), locale).format(dateTime).toString();
    } else if (days > 1 && days <= 7) {
      return DateFormat(MyFunctions.getWeekDayTimePattern(locale), locale).format(dateTime).toString();
    } else if (days == 1) {
      return DateFormat(MyFunctions.getYesterdayTimePattern(locale), locale).format(dateTime).toString();
    } else if (hours >= 1) {
      return MyFunctions.geHoursAgoPattern(locale, hours);
    } else if (minutes >= 1) {
      return MyFunctions.geMinutesAgoPattern(locale, minutes);
    } else {
      if (locale == 'uz') {
        return 'Hozirgina';
      }
      if (locale == 'ru') {
        return 'Только что';
      }
      return 'Just now';
    }
  }

  static String geMinutesAgoPattern(String locale, int minutesAgo) {
    if (locale == 'uz') {
      return "$minutesAgo daqiqa oldin";
    }
    if (locale == 'ru') {
      return "$minutesAgo мин. назад";
    }
    return "$minutesAgo minutes ago";
  }

  static String geHoursAgoPattern(String locale, int hoursAgo) {
    if (locale == 'uz') {
      return "$hoursAgo soat oldin";
    }
    if (locale == 'ru') {
      return "$hoursAgo ч. назад";
    }
    return "$hoursAgo hours ago";
  }

  static String getYesterdayTimePattern(String locale) {
    if (locale == 'uz') {
      return "'Kecha' HH:mm 'da'";
    }
    if (locale == 'ru') {
      return "'Вчера' в HH:mm";
    }
    return "'Yesterday' 'at' HH:mm";
  }

  static String getWeekDayTimePattern(String locale) {
    if (locale == 'uz') {
      return "EEEE HH:mm 'da'";
    }
    if (locale == 'ru') {
      return "EEEE 'в' HH:mm";
    }
    return "EEEE 'at' HH:mm";
  }

  static String getMonthTimePattern(String locale) {
    if (locale == 'uz') {
      return "d MMMM HH:mm 'da'";
    }
    if (locale == 'ru') {
      return "d MMMM 'в' HH:mm ";
    }
    return "MMMM M 'at' HH:mm a";
  }

  static String getFullDatePattern(String locale) {
    if (locale == 'uz') {
      return "d MMMM y 'yil'";
    }
    if (locale == 'ru') {
      return "d MMMM y 'г.'";
    }
    return "MMMM M, y";
  }

  static String getParkingTitle(bool isPayedParkingStarted) {
    if (!isPayedParkingStarted) {
      return NavigatorLocaleKeys.payed_parking_will_start;
    } else {
      return NavigatorLocaleKeys.payed_parking_is_going;
    }
  }

  static List<int> getListOfIntFromDuration(Duration difference) {
    final time = List<int>.filled(5, 0);
    final days = difference.inDays;
    final hours = difference.inHours;
    final minutes = difference.inMinutes - hours * 60;
    final seconds = difference.inSeconds - hours * 3600 - minutes * 60;
    final milliseconds = difference.inMilliseconds - hours * 3600000 - minutes * 60000 - seconds * 1000;
    time[0] = days;
    time[1] = hours;
    time[2] = minutes;
    time[3] = seconds;
    time[4] = milliseconds;
    return time;
  }

  static Duration getDifferenceBetweenDatesInDuration(String firstDate, String secondDate) {
    final first = DateTime.parse(firstDate);
    final second = DateTime.parse(secondDate);
    return second.difference(first);
  }

  static String getDifferenceBetweenDatesInString(Duration difference, BuildContext context) {
    StringBuffer sb = StringBuffer();
    final time = MyFunctions.getListOfIntFromDuration(difference);
    final days = time[0];
    final hours = time[1];
    final minutes = time[2];
    final seconds = time[3];

    if (days == 0 && hours == 0 && minutes == 0 && seconds == 0) {
      return '-';
    }
    if (days != 0) {
      sb.write("$days ${context.localize(MyFunctions.getDaysDueToQuantity(days))} ");
    }
    if (hours != 0) {
      sb.write("$hours ${context.localize(MyFunctions.getHoursDueToQuantity(hours))} ");
    }
    if (minutes != 0) {
      sb.write("$minutes ${context.localize(MyFunctions.getMinutesDueToQuantity(minutes))} ");
    }
    if (seconds != 0) {
      sb.write("$seconds ${context.localize(MyFunctions.getSecondsDueToQuantity(seconds))} ");
    }
    return sb.toString();
  }

  static String getDaysDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.day_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.day_singular_genitive;
    }
    return NavigatorLocaleKeys.day_plural_genitive;
  }

  static String getVotesDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.vote_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.vote_plural_nominative;
    }
    return NavigatorLocaleKeys.vote_plural_genitive;
  }

  static String getHoursDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.hour_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.hour_singular_genitive;
    }
    return NavigatorLocaleKeys.hour_plural_genitive;
  }

  static String getMinutesDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.minute_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.minute_plural_nominative;
    }
    return NavigatorLocaleKeys.minute_plural_genitive;
  }

  static String getSecondsDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.second_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.second_plural_nominative;
    }
    return NavigatorLocaleKeys.second_plural_genitive;
  }

  static String getEventTime(String dateTime) {
    if (dateTime.isEmpty) {
      return '';
    }
    final parsed = DateFormat('yyyy-MM-ddTHH:mm').parse(dateTime);
    final time = DateFormat("HH:mm").format(parsed).toString();
    final date = DateFormat("dd.MM.yyyy").format(parsed).toString();
    return '$time, $date';
  }

  static String formatCurrency(String value) {
    final String number =
        NumberFormat.decimalPatternDigits(decimalDigits: 2).format(num.parse(value)).replaceAll(",", " ");
    final parts = number.split('.');
    return "${parts.last == '00' ? parts.first : number} UZS";
  }

  static String formatDecimal(num value) {
    final String number = NumberFormat.decimalPatternDigits(decimalDigits: 2).format(value).replaceAll(",", " ");
    final parts = number.split('.');
    return parts.last == '00'
        ? parts.first
        : parts.last.endsWith("0")
            ? "${parts.first}.${parts.last.replaceAll("0", "")}"
            : number;
  }

  static String formatNumber(String number) {
    final rNumber = number.replaceAll(' ', '').replaceAll('.', '').replaceAll(',', '').split('').reversed.join();
    String formatted = '';
    for (int i = 0; i < rNumber.length; i++) {
      if ((i + 1) % 3 == 0 && i != rNumber.length - 1) {
        formatted = ' ${rNumber[i]}$formatted';
      } else {
        formatted = rNumber[i] + formatted;
      }
    }
    return formatted;
  }

  static String getNameOfCar(String name, String customName) {
    if (name.isNotEmpty) {
      return name;
    }
    return customName;
  }

  static int carNumberType(String number) {
    if (RegExp("^[0-9]{2}[A-Z]{1}[0-9]{3}[A-Z]{2}\$").hasMatch(number)) {
      return 1;
    } else if (RegExp("^[0-9]{5}[A-Z]{3}\$").hasMatch(number)) {
      return 2;
    } else if (RegExp("^UN[0-9]{4}\$").hasMatch(number)) {
      return 3;
    } else if (RegExp("^CMD[0-9]{4}\$").hasMatch(number)) {
      return 4;
    } else if (RegExp("^T[0-9]{6}\$").hasMatch(number)) {
      return 5;
    } else if (RegExp("^[0-9]{2}M[0-9]{4,6}\$").hasMatch(number)) {
      return 6;
    } else if (RegExp("^[0-9]{2}H[0-9]{4,6}\$").hasMatch(number)) {
      return 7;
    }
    return 0;
  }

  static String getCarNumberType(int type) => CarNumberType.values.firstWhere((e) => e.type.contains(type)).value ?? '';

  static String getFormattedDate(DateTime dateTime) {
    return DateFormat("dd.MM.yyyy").format(dateTime).toString();
  }

  static String getFormattedTime(DateTime dateTime) {
    Duration difference = DateTime.now().difference(dateTime);
    if (difference.inDays == 1) {
      return NavigatorLocaleKeys.yesterday.tr();
    } else if (difference.inDays < 1) {
      return DateFormat('dd.MMM.yyyy').format(dateTime).toLowerCase();
    } else {
      return '${difference.inSeconds} ago';
    }
  }

  static String getFormattedTimerTime(int ticks, {bool includeHours = false}) {
    final buffer = StringBuffer();

    if (includeHours) {
      final hours = (ticks / 3600).floor();
      if (hours < 10) {
        buffer.write('0');
      }
      buffer.write(hours);
      buffer.write(':');
    }

    final minutes = ((ticks % 3600) / 60).floor();
    if (minutes < 10) {
      buffer.write('0');
    }
    buffer.write(minutes);
    buffer.write(':');

    final seconds = (ticks % 60).floor();
    if (seconds < 10) {
      buffer.write('0');
    }
    buffer.write(seconds);

    return buffer.toString();
  }

  static String getStationDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.station_singular;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.station_plural_nominative;
    }
    return NavigatorLocaleKeys.station_plural_genitive;
  }

  static String getSpotsDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return NavigatorLocaleKeys.station_singular;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) && !isBetweenTenAndTwenty) {
      return NavigatorLocaleKeys.station_plural_nominative;
    }
    return NavigatorLocaleKeys.station_plural_genitive;
  }

  static Future<bool> needToUpdate(String newVersion) async {
    final isValidNumber = isValidVersionNumber(newVersion);
    if (!isValidNumber) {
      return false;
    }
    final isGreater = await isNewVersionGreater(newVersion);
    return isGreater;
  }

  static bool isValidVersionNumber(String newVersion) => RegExp('^[0-9].[0-9].[0-9]').hasMatch(newVersion);

  static Future<bool> isNewVersionGreater(String newVersion) async {
    final cV = await currentVersionAsync;
    final newVersionList = newVersion.split('.');
    final currentVersionList = cV.split('.');
    for (int i = 0; i < newVersionList.length; i++) {
      if (int.parse(newVersionList[i]) > int.parse(currentVersionList[i])) {
        return true;
      }
    }
    return false;
  }

  static Future<String> get currentVersionAsync async {
    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;
    await StorageRepository.putString(StorageKeys.currentAppVersion, currentVersion);
    return currentVersion;
  }

  static String getCurrentVersionSync() {
    final version = StorageRepository.getString(StorageKeys.currentAppVersion);
    return 'V $version';
  }

  static ThemeMode getThemeMode() {
    final themeMode = StorageRepository.getString(StorageKeys.themeMode);
    if (themeMode == 'light') {
      return ThemeMode.light;
    }
    if (themeMode == 'dark') {
      return ThemeMode.dark;
    }
    // if (themeMode == 'system') {
    //   return ThemeMode.system;
    // }
    return ThemeMode.light;
  }

  static AppTheme getAppTheme() {
    final themeMode = StorageRepository.getString(StorageKeys.themeMode);
    if (themeMode == 'light') {
      return AppTheme.light;
    }
    if (themeMode == 'dark') {
      return AppTheme.dark;
    }
    // final brightness =
    //     WidgetsBinding.instance.platformDispatcher.platformBrightness;
    // final theme =
    //     brightness == Brightness.light ? AppTheme.light : AppTheme.dark;
    return AppTheme.light;
  }

  static Future<ImageInfo> getImageInfo(BuildContext context, String image) async {
    AssetImage assetImage = AssetImage(image);
    ImageStream stream = assetImage.resolve(createLocalImageConfiguration(context));
    Completer<ImageInfo> completer = Completer();
    stream.addListener(ImageStreamListener((ImageInfo imageInfo, _) {
      return completer.complete(imageInfo);
    }));
    return completer.future;
  }

  static Future<Uint8List?> createImageFromWidget(
    Widget widget, {
    Size? logicalSize,
    Size? imageSize,
  }) async {
    final repaintBoundary = RenderRepaintBoundary();
    logicalSize ??= ui.window.physicalSize / ui.window.devicePixelRatio;
    imageSize ??= ui.window.physicalSize;
    assert(logicalSize.aspectRatio == imageSize.aspectRatio, 'logicalSize and imageSize must not be the same');
    final renderView = RenderView(
      // window: ui.window,
      child: RenderPositionedBox(alignment: Alignment.center, child: repaintBoundary),
      configuration: ViewConfiguration(
        devicePixelRatio: 1,
        logicalConstraints: BoxConstraints.tight(logicalSize),
      ),
      view: ui.window,
    );
    final pipelineOwner = PipelineOwner();
    final buildOwner = BuildOwner(focusManager: FocusManager());
    pipelineOwner.rootNode = renderView;
    renderView.prepareInitialFrame();
    final rootElement = RenderObjectToWidgetAdapter<RenderBox>(
      container: repaintBoundary,
      child: Directionality(
        textDirection: ui.TextDirection.ltr,
        child: widget,
      ),
    ).attachToRenderTree(buildOwner);
    buildOwner.buildScope(rootElement);
    buildOwner
      ..buildScope(rootElement)
      ..finalizeTree();
    pipelineOwner
      ..flushLayout()
      ..flushCompositingBits()
      ..flushPaint();
    // await Future.delayed(const Duration(milliseconds: 200));
    final image = await repaintBoundary.toImage(pixelRatio: imageSize.width / logicalSize.width);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  // static ImageInfo getImage(String type,FuelEntity fuel,bool isOpenNow){
  //   if(type=='petrol'){
  //     if(isOpenNow){
  //       return MapSources.petrolImages['inactive']!;
  //     }
  //     if(fuel.discount){
  //       return MapSources.petrolImages['discount']!;
  //     }
  //     if(fuel.cheapest){
  //       return MapSources.petrolImages['cheapest']!;
  //     }
  //     return MapSources.petrolImages['simple']!;
  //   }
  //   if(type=='methane'){
  //     if(isOpenNow){
  //       return MapSources.methaneImages['inactive']!;
  //
  //     }
  //     if(fuel.discount){
  //       return MapSources.methaneImages['discount']!;
  //     }
  //     if(fuel.cheapest){
  //       return MapSources.methaneImages['cheapest']!;
  //     }
  //     return MapSources.methaneImages['simple']!;
  //   }
  //   if(type=='propane'){
  //     if(isOpenNow){
  //       return MapSources.propaneImages['inactive']!;
  //
  //     }
  //     if(fuel.discount){
  //       return MapSources.propaneImages['discount']!;
  //     }
  //     if(fuel.cheapest){
  //       return MapSources.propaneImages['cheapest']!;
  //     }
  //     return MapSources.propaneImages['simple']!;
  //   }
  //   if(type=='diesel'){
  //     if(isOpenNow){
  //       return MapSources.dieselImages['inactive']!;
  //     }
  //     if(fuel.discount){
  //       return MapSources.dieselImages['discount']!;
  //     }
  //     if(fuel.cheapest){
  //       return MapSources.dieselImages['cheapest']!;
  //     }
  //     return MapSources.dieselImages['simple']!;
  //   }
  //   return MapSources.petrolImages['simple']!;
  // }

  static Future<Position?> getCurrentLocation() async {
    try {
      final position = Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      return position;
    } on Exception {
      return null;
    }
  }

  static Future<LocationPermissionStatus> getWhetherPermissionGranted() async {
    try {
      final isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isLocationServiceEnabled) {
        return LocationPermissionStatus.locationServiceDisabled;
      }
      final geoPermission = await Geolocator.checkPermission();
      if (geoPermission == LocationPermission.denied || geoPermission == LocationPermission.deniedForever) {
        final permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
          return LocationPermissionStatus.permissionGranted;
        } else {
          return LocationPermissionStatus.permissionDenied;
        }
      }
      if (geoPermission == LocationPermission.always || geoPermission == LocationPermission.whileInUse) {
        return LocationPermissionStatus.permissionGranted;
      } else {
        return LocationPermissionStatus.permissionDenied;
      }
    } on Exception {
      return LocationPermissionStatus.permissionDenied;
    }
  }

  static String getFormattedLeftDate(DateTime dateTime) {
    final durationDifference = dateTime.difference(DateTime.now());
    final months = durationDifference.inDays ~/ 30;
    final days = durationDifference.inDays % 30;
    final hours = durationDifference.inHours % 24;
    final minutes = durationDifference.inMinutes % 60;
    final StringBuffer stringBuffer = StringBuffer();
    if (months > 0) {
      stringBuffer.write('$months oy ');
    }
    if (days > 0) {
      stringBuffer.write('$days kun ');
    }
    if (hours > 0) {
      stringBuffer.write('$hours soat ');
    }
    if (minutes > 0) {
      stringBuffer.write('$minutes daqiqa');
    }

    return stringBuffer.toString();
  }

  static bool shouldDisableFuelPrice(List<YourReportsEntity>? fuelPrices) {
    if (fuelPrices != null &&
        fuelPrices.isNotEmpty &&
        getFormattedLeftDate(DateTime.parse(fuelPrices.first.nextReportAt)).isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  // // return AppIcons.petrolLocation;
  // //     }
  // //     if (fuelType == 'methane') {
  // //       return AppIcons.gasLocation;
  // //     }
  // //     if (fuelType == 'propane') {
  // //       return AppIcons.gasLocation;
  // //     }
  // //     if (fuelType == 'diesel') {
  // //       return AppIcons.dieselLocation;

  static preCacheNecessaryIcons(BuildContext context) async {
    List<String> icons = [
      AppIcons.dieselLocation,
      AppIcons.petrolLocation,
      AppIcons.dieselLocation,
      AppIcons.union,
      AppIcons.twoUnions,
    ];
    for (final icon in icons) {
      final loader = SvgAssetLoader(icon);
      await svg.cache.putIfAbsent(loader.cacheKey(context), () => loader.loadBytes(context));
    }
  }
}
