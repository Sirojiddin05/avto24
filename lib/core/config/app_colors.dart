import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  // https://www.color-blindness.com/color-name-hue/
  static const white = Color(0xFFFFFFFF);
  static const white2 = Color(0xFFFDFDFD);
  static const black = Color(0xff000000);
  static const nero = Color(0xFF141414);
  static const amaranth = Color(0xFFE93B50);
  static const darkTurquoise = Color(0xFF02BFDF);
  static const brightSun = Color(0xFFEBC032);
  static const brightSun3 = Color(0xffEBBF32);
  static const solitude = Color(0xffF2F2F7);
  static const zircon = Color(0xffDFE7E8);
  static const baliHai = Color(0xff8898AA);
  static const cyprus = Color(0xff061018);
  static const blueBayoux = Color(0xff667779);
  static const limeGreen = Color(0xff34C759);
  static const taxBreak = Color(0xff4D696E);
  static const geyser = Color(0xffC6CECB);
  static const zumThor = Color(0xffC6CDCE);
  static const darkGray = Color(0xff9E9E9E);
  static const fieldBorderZircon = Color(0xffDFE1E5);
  static const jungleMist = Color(0xffB5C3C4);
  static const whiteSmoke = Color(0xffE5E5E5);
  static const gullGrey = Color(0xffAFB2B3);
  static const whiteLilac = Color(0xffDFDFE1);
  static const lillyWhite = Color(0xffEDF0EF);
  static const dodgerBlue = Color(0xff2684FC);
  static const slateGrey = Color(0xff768194);
  static const ebonyClay = Color(0xff32363E);
  static const conifer = Color(0xffCAE160);
  static const conifer2 = Color(0xffCAE161);
  static const fruitSalad = Color(0xff54B057);
  static const freeSpeechBlue = Color(0xff4048C4);
  static const kournikova = Color(0xffF7CB48);
  static const deepFir = Color(0xff0F221B);
  static const redOrange = Color(0xffFF3B30);
  static const tangaroa = Color(0xff121C25);
  static const tangaroa2 = Color(0xff101921);
  static const lavender = Color(0xffECF3FA);
  static const shuttleGrey = Color(0xff596066);
  static const solitude2 = Color(0xffF5F6F7);
  static const aliceBlue = Color(0xffE8F0FE);
  static const prussianBlue = Color(0xff022F5E);
  static const lightSlateGrey = Color(0xff7B979C);
  static const amazon = Color(0xff347143);
  static const himalaya = Color(0xff716334);
  static const dividerSolitude = Color(0xffF3F5F6);
  static const sun = Color(0xffEBA132);
  static const summerSky = Color(0xff26A4E3);
  static const dodgerBlue1 = Color(0xff4489F7);
  static const dodgerBlue2 = Color(0xff4489F7);
  static const ghost = Color(0xffC8C9CF);
  static const blackPearl = Color(0xff1E272E);
  static const blackPearl1 = Color(0xff11171C);
  static const malibu = Color(0xff57A4E0);
  static const raven = Color(0xff666E79);
  static const eastBay = Color(0xff4D5B6E);
  static const grey = Color(0xff4d5b6e);
  static const componentShadow1 = Color(0x23121C25);
  static const componentShadow2 = Color(0x0C121C25);
  static const selectedTabBadge = Color(0xFFE8F0FE);
  static const moderation = Color(0xFFF3C63E);
  static const flagBg = Color(0xFF8D9AA7);
  static const secondaryText = Color(0xFF8E9BA8);
  static const moderationBG = Color(0xFFFD9459);
  static const moderationApproved = Color(0xFF00B67A);
  static const moderationRejected = Color(0xFFEC7E7F);
  static const transparent = Color(0x00000000);
  static const internationOrange = Color(0xffFC5511);
  static const limeGreen1 = Color(0xff34C759);
  static const bottomsheetIndicator = Color(0xFFC6CFD7);
  static const scaffoldBackground = Color(0xFFF5F7F6);
  static const disableButton = Color(0xFFE0E5E9);
  static const mediaBack = Color(0xFF0F171F);
  static const negativeButton = Color(0xFFFDEAEA);
  static const greenIcon = Color(0xFF16CC53);
  static const errorText = Color(0xFFE52E30);
  static const deepSkyBlue = Color(0xFF00C2FF);
  static const solitude1 = Color(0xFFDFE3E8);
  static const aliceBlue1 = Color(0xFFE9F2FE);
  static const heather = Color(0xffACB7C1);

  static final cyprusRipple30 = AppColors.cyprus.withAlpha(30);
  static final primaryRipple30 = AppColors.dodgerBlue.withAlpha(30);
  static const List<Color> stationActiveGradient = [
    Color(0xff0AE8FE),
    Color(0xff2A83FF),
  ];

  static List<BoxShadow> notificationSingleReviewShadow = [
    const BoxShadow(
      color: AppColors.componentShadow1,
      blurRadius: 20,
      offset: Offset(4, 6),
      spreadRadius: 2,
    )
  ];

  static List<BoxShadow> componentShadow = [
    const BoxShadow(
      color: AppColors.componentShadow1,
      blurRadius: 20,
      offset: Offset(0, 6),
      spreadRadius: -12,
    ),
    const BoxShadow(
      color: AppColors.componentShadow2,
      blurRadius: 1,
      offset: Offset(0, 2),
      spreadRadius: -1,
    )
  ];

  static const brightSun2 = Color(0xffEBC032);
}
