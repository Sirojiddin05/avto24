import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:cached_video_player_plus/cached_video_player_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/config/map_sources.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/app_theme.dart';
import 'package:i_watt_app/core/util/enums/car_number_type.dart';
import 'package:i_watt_app/core/util/enums/connector_status.dart';
import 'package:i_watt_app/core/util/enums/gasoline_types_enum.dart';
import 'package:i_watt_app/core/util/enums/location_permission_status.dart';
import 'package:i_watt_app/core/util/enums/other_fuel_types.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:i_watt_app/service_locator.dart';
import 'package:intl/intl.dart' as intl;
import 'package:package_info_plus/package_info_plus.dart';

class MyFunctions {
  const MyFunctions._();

  static Future<void> setLocationPinImages(BuildContext context) async {
    final List<String> keys = [
      'simple',
      'inactive',
      'discount',
      'cheapest',
    ];
    final petrolCases = [
      AppImages.petrolLocationSimple,
      AppImages.petrolLocationInActive,
      AppImages.petrolLocationDiscount,
      AppImages.petrolLocationCheapest,
    ];
    final methaneCases = [
      AppImages.methaneLocationSimple,
      AppImages.methaneLocationInActive,
      AppImages.methaneLocationDiscount,
      AppImages.methaneLocationCheapest,
    ];
    final propaneCases = [
      AppImages.propaneLocationSimple,
      AppImages.propaneLocationInActive,
      AppImages.propaneLocationDiscount,
      AppImages.propaneLocationCheapest,
    ];
    final dieselCases = [
      AppImages.dieselLocationSimple,
      AppImages.dieselLocationInActive,
      AppImages.dieselLocationDiscount,
      AppImages.dieselLocationCheapest,
    ];
    for (int i = 0; i < keys.length; i++) {
      final petrolImage = await MyFunctions.getImageInfo(context, petrolCases[i]);
      MapSources.petrolImages.putIfAbsent(keys[i], ()=>petrolImage);
      final methaneImage = await MyFunctions.getImageInfo(context, methaneCases[i]);
      MapSources.methaneImages.putIfAbsent(keys[i], ()=>methaneImage);
      final propaneImage = await MyFunctions.getImageInfo(context, propaneCases[i]);
      MapSources.propaneImages.putIfAbsent(keys[i], ()=>propaneImage);
      final dieselImage = await MyFunctions.getImageInfo(context, dieselCases[i]);
      MapSources.dieselImages.putIfAbsent(keys[i], ()=>dieselImage);
    }
    final chargerImage = await MyFunctions.getImageInfo(context, AppImages.chargeLocation);
    MapSources.chargerImage.putIfAbsent('simple', ()=>chargerImage);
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

  static String getDistanceValue(double dist) {
    final distance = dist.toStringAsFixed(1);
    return '$distance ${LocaleKeys.km.tr()}';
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

  static Future<String?> getEncryptionKey() async {
    final key = await secureStorage.read(key: StorageKeys.encryptionKey);
    return key;
  }

  static String getDate(BuildContext context, {required String date}) {
    if (date.isNotEmpty) {
      int days = DateTime.now().difference(DateTime.parse(date)).inDays;
      int hours = DateTime.now().difference(DateTime.parse(date)).inHours;
      int minutes = DateTime.now().difference(DateTime.parse(date)).inMinutes;
      if (days < 4) {
        if (days > 365) {
          return "${(days / 365).truncate()} yil avval";
          // "${(days / 365).truncate()} ${context.read<LocaleBloc>().state.localeEntity.year} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (days > 30) {
          return "${(days / 30).truncate()} oy avval";
          // "${(days / 30).truncate()} ${context.read<LocaleBloc>().state.localeEntity.month} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (days != 0) {
          return "$days kun avval";
          // "$days ${context.read<LocaleBloc>().state.localeEntity.day} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (hours != 0) {
          return "$hours soat avval";
          // "$hours ${context.read<LocaleBloc>().state.localeEntity.hour} ${context.read<LocaleBloc>().state.localeEntity.ago}";
        } else if (days < 1) {
          return "bugun ${date.substring(11, 16)}";

          // "${context.read<LocaleBloc>().state.localeEntity.today} ${date.substring(11, 16)}";
        }
      } else {
        String formattedDate =
            intl.DateFormat('dd.MM.yyyy').format(DateTime.parse(date));
        return formattedDate;
      }
      if (minutes > 0) {
        return "$minutes daqiqa avval";
        // "$minutes ${context.read<LocaleBloc>().state.localeEntity.minute} ${context.read<LocaleBloc>().state.localeEntity.ago}";
      } else {
        return 'Hozir';
        // context.read<LocaleBloc>().state.localeEntity.now;
      }
    } else {
      return "";
    }
  }

  static String getNotificationCreatedTime(String locale, String createdAt) {
    final dateTime = DateTime.parse(createdAt).toLocal();
    Duration difference = DateTime.now().difference(dateTime);
    final years = difference.inDays ~/ 365;
    final days = difference.inDays;
    final hours = difference.inHours;
    final minutes = difference.inMinutes;
    if (years > 0) {
      return DateFormat(MyFunctions.getFullDatePattern(locale), locale)
          .format(dateTime)
          .toString();
    } else if (days > 7) {
      return DateFormat(MyFunctions.getFullDatePattern(locale), locale)
          .format(dateTime)
          .toString();
    } else if (days > 1 && days <= 7) {
      return DateFormat(MyFunctions.getWeekDayTimePattern(locale), locale)
          .format(dateTime)
          .toString();
    } else if (days == 1) {
      return DateFormat(MyFunctions.getYesterdayTimePattern(locale), locale)
          .format(dateTime)
          .toString();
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
      return LocaleKeys.payed_parking_will_start;
    } else {
      return LocaleKeys.payed_parking_is_going;
    }
  }

  static List<int> getDifferenceBetweenTwoDates(
      String firstDate, String secondDate) {
    final time = List<int>.filled(5, 0);
    final first = DateTime.parse(firstDate);
    final second = DateTime.parse(secondDate);
    final difference = second.difference(first);
    final days = difference.inDays;
    final hours = difference.inHours;
    final minutes = difference.inMinutes - hours * 60;
    final seconds = difference.inSeconds - hours * 3600 - minutes * 60;
    final milliseconds = difference.inMilliseconds -
        hours * 3600000 -
        minutes * 60000 -
        seconds * 1000;
    time[0] = days;
    time[1] = hours;
    time[2] = minutes;
    time[3] = seconds;
    time[4] = milliseconds;
    return time;
  }

  static String getDaysDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return LocaleKeys.day_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) &&
        !isBetweenTenAndTwenty) {
      return LocaleKeys.day_singular_genitive;
    }
    return LocaleKeys.day_plural_genitive;
  }

  static String getHoursDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return LocaleKeys.hour_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) &&
        !isBetweenTenAndTwenty) {
      return LocaleKeys.hour_singular_genitive;
    }
    return LocaleKeys.hour_plural_genitive;
  }

  static String getMinutesDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return LocaleKeys.minute_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) &&
        !isBetweenTenAndTwenty) {
      return LocaleKeys.minute_plural_nominative;
    }
    return LocaleKeys.minute_plural_genitive;
  }

  static String getSecondsDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return LocaleKeys.second_singular_nominative;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) &&
        !isBetweenTenAndTwenty) {
      return LocaleKeys.second_plural_nominative;
    }
    return LocaleKeys.second_plural_genitive;
  }

  static String getEventTime(String dateTime) {
    if (dateTime.isEmpty) {
      return '';
    }
    final parsed = DateTime.parse(dateTime);
    DateFormat();
    final time = DateFormat("hh:mm").format(parsed).toString();
    final date = DateFormat("dd.MM.yyyy").format(parsed).toString();
    return '$time, $date';
  }

  static String formatNumber(String number) {
    final rNumber = number
        .replaceAll(' ', '')
        .replaceAll('.', '')
        .replaceAll(',', '')
        .split('')
        .reversed
        .join();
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

  static String getCarNumberType(int type) =>
      CarNumberType.values.firstWhere((e) => e.type.contains(type)).value ?? '';

  static String getFormattedDate(DateTime dateTime) {
    return DateFormat("dd.MM.yyyy").format(dateTime).toString();
  }

  static String getFormattedTime(DateTime dateTime) {
    Duration difference = DateTime.now().difference(dateTime);
    if (difference.inDays == 1) {
      return LocaleKeys.yesterday.tr();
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
      return LocaleKeys.station_singular;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) &&
        !isBetweenTenAndTwenty) {
      return LocaleKeys.station_plural_nominative;
    }
    return LocaleKeys.station_plural_genitive;
  }

  static String getSpotsDueToQuantity(int quantity) {
    final isLastDigitOne = quantity % 10 == 1;
    if (isLastDigitOne && quantity != 11) {
      return LocaleKeys.station_singular;
    }
    final isLastDigitTwo = quantity % 10 == 2;
    final isLastDigitThree = quantity % 10 == 3;
    final isLastDigitFour = quantity % 10 == 4;
    final isBetweenTenAndTwenty = quantity > 10 && quantity < 20;
    if ((isLastDigitTwo || isLastDigitThree || isLastDigitFour) &&
        !isBetweenTenAndTwenty) {
      return LocaleKeys.station_plural_nominative;
    }
    return LocaleKeys.station_plural_genitive;
  }

  static Future<bool> needToUpdate(String newVersion) async {
    final isValidNumber = isValidVersionNumber(newVersion);
    if (!isValidNumber) {
      return false;
    }
    final isGreater = await isNewVersionGreater(newVersion);
    return isGreater;
  }

  static bool isValidVersionNumber(String newVersion) =>
      RegExp('^[0-9].[0-9].[0-9]').hasMatch(newVersion);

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
    await StorageRepository.putString(
        StorageKeys.currentAppVersion, currentVersion);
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

  static Future<ImageInfo> getImageInfo(
      BuildContext context, String image) async {
    AssetImage assetImage = AssetImage(image);
    ImageStream stream =
        assetImage.resolve(createLocalImageConfiguration(context));
    Completer<ImageInfo> completer = Completer();
    stream.addListener(ImageStreamListener((ImageInfo imageInfo, _) {
      return completer.complete(imageInfo);
    }));
    return completer.future;
  }

  static Future<Uint8List> getFuelLocationImage({
    required BuildContext context,
    required List<Map<String, FuelEntity>> fuelTypes,
    bool isOpenNow= false,
    int width = 240,
    int height = 266,
  }) async {
    final fuel = fuelTypes.first;
    final fuelType = fuel.keys.first;
    final fuelValue = fuel.values.first;
    final pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = Colors.red;
    final image = getImage(fuelType,fuelValue,isOpenNow);
    canvas.drawImage(
        image.image,
      const Offset(0, 0),
      paint,
    );
    TextPainter painter = TextPainter(textDirection: ui.TextDirection.ltr);
    painter.text = TextSpan(
      text: fuelValue.price.toString(),
      style: Theme.of(context)
          .textTheme
          .labelLarge
          ?.copyWith(fontSize: 40, color: AppColors.white),
    );
    painter.layout();
    late final Offset textOffset;
    if(fuelValue.discount){
      textOffset = Offset(width/3.6,4);
    }else if(fuelValue.cheapest){
      textOffset = Offset(width/2.7,4);
    }else{
      if(fuelType=='methane'||fuelType=='propane'){
        textOffset = Offset(width/3,4);
      }else{
        textOffset = Offset(width/3.1,4);

      }
    }
    painter.paint(
      canvas,
       textOffset,
    );
    final img = await pictureRecorder.endRecording().toImage(width, height);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List() ?? Uint8List(0);
  }

  static Future<Uint8List> getChargeLocationImage({
     required List<ConnectorStatus> statuses,
    int width = 220,
    int height = 220,
     bool adjustSaturation = false,
     String price = '',
     bool isCheapest = false,
     bool isDiscount = false,
     bool isOpen = true,
     bool isFastCharger = false,
  }) async {
    final pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = Colors.red;
    final image = MapSources.chargerImage['simple']!;
    canvas.drawImage(
      image.image,
      const Offset(0, 0),
      paint,
    );
    final x = width / 2;
    final y = height / 2;
    Rect rect = Rect.fromCircle(center: Offset(x+18, y+18), radius: width / 3.2);
    final List<Paint> paints = List.generate(statuses.length, (index) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..shader
        ..strokeWidth = 9;
      paint.color = isOpen ? statuses[index].color : AppColors.jungleMist;
      return paint;
    });
    if (statuses.length > 1) {
      const availableSpace = 2 * pi;
      const indentSingleLength = pi / 12;
      final indentFullLength = statuses.length * indentSingleLength;
      final lengthOfStatus = (availableSpace - indentFullLength) / statuses.length;
      double startAngle = (3 * pi / 2) + indentSingleLength / 2;
      for (int i = 0; i < statuses.length; i++) {
        canvas.drawArc(
          rect,
          startAngle,
          lengthOfStatus, // Sweep angle (adjust as needed)
          false,
          paints[i],
        );
        startAngle = startAngle + lengthOfStatus + indentSingleLength;
      }
    }else{
      canvas.drawArc(
        rect,
        0,
        2 * pi,
        false,
        paints[0],
      );
    }
    final img = await pictureRecorder.endRecording().toImage(width, height);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List() ?? Uint8List(0);
  }



  static ImageInfo getImage(String type,FuelEntity fuel,bool isOpenNow){
    if(type=='petrol'){
      if(isOpenNow){
        return MapSources.petrolImages['inactive']!;
      }
      if(fuel.discount){
        return MapSources.petrolImages['discount']!;
      }
      if(fuel.cheapest){
        return MapSources.petrolImages['cheapest']!;
      }
      return MapSources.petrolImages['simple']!;
    }
    if(type=='methane'){
      if(isOpenNow){
        return MapSources.methaneImages['inactive']!;

      }
      if(fuel.discount){
        return MapSources.methaneImages['discount']!;
      }
      if(fuel.cheapest){
        return MapSources.methaneImages['cheapest']!;
      }
      return MapSources.methaneImages['simple']!;
    }
    if(type=='propane'){
      if(isOpenNow){
        return MapSources.propaneImages['inactive']!;

      }
      if(fuel.discount){
        return MapSources.propaneImages['discount']!;
      }
      if(fuel.cheapest){
        return MapSources.propaneImages['cheapest']!;
      }
      return MapSources.propaneImages['simple']!;
    }
    if(type=='diesel'){
      if(isOpenNow){
        return MapSources.dieselImages['inactive']!;
      }
      if(fuel.discount){
        return MapSources.dieselImages['discount']!;
      }
      if(fuel.cheapest){
        return MapSources.dieselImages['cheapest']!;
      }
      return MapSources.dieselImages['simple']!;
    }
    return MapSources.petrolImages['simple']!;
  }
  // Color getColor() {
  //     if (!isOpen) {
  //       return AppColors.jungleMist;
  //     }
  //     if (fuelType == 'petrol') {
  //       return AppColors.dodgerBlue;
  //     }
  //     if (fuelType == 'methane') {
  //       return AppColors.limeGreen;
  //     }
  //     if (fuelType == 'propane') {
  //       return AppColors.internationOrange;
  //     }
  //
  //     return AppColors.solitude1;
  //   }

  // Offset getOffsetOfText(String type){
  //   return ;
  // }

  static Future<Position?> getCurrentLocation() async {
    try {
      final position =
          Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      return position;
    } on Exception {
      return null;
    }
  }

  static Future<LocationPermissionStatus> getWhetherPermissionGranted() async {
    try {
      final isLocationServiceEnabled =
          await Geolocator.isLocationServiceEnabled();
      if (!isLocationServiceEnabled) {
        return LocationPermissionStatus.locationServiceDisabled;
      }
      final geoPermission = await Geolocator.checkPermission();
      if (geoPermission == LocationPermission.denied ||
          geoPermission == LocationPermission.deniedForever) {
        final permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.always ||
            permission == LocationPermission.whileInUse) {
          return LocationPermissionStatus.permissionGranted;
        } else {
          return LocationPermissionStatus.permissionDenied;
        }
      }
      if (geoPermission == LocationPermission.always ||
          geoPermission == LocationPermission.whileInUse) {
        return LocationPermissionStatus.permissionGranted;
      } else {
        return LocationPermissionStatus.permissionDenied;
      }
    } on Exception {
      return LocationPermissionStatus.permissionDenied;
    }
  }
}
