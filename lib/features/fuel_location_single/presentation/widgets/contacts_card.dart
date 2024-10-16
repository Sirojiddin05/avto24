import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/pop_up_status.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/contacts_card_row.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:i_watt_app/features/common/domain/entities/id_name_entity.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/contacts_card_row.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:url_launcher/url_launcher_string.dart';

class FuelContactsCard extends StatelessWidget {
  final String email;
  final String phone;
  final String website;
  final MapStationDetailEntity fuelDetail;
  // final List<IdNameEntity> socialMedia;
  const FuelContactsCard({
    super.key,
    required this.email,
    required this.phone,
    required this.website,
    required this.fuelDetail,
    // required this.socialMedia,
  });

  Widget socialMedia(
          {required String url, required String text, required String icon}) =>
      WScaleAnimation(
        onTap: () {
          launchUrlString(url, mode: LaunchMode.externalApplication);
        },
        child: Row(
          children: [
            Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.solitude),
                child: SvgPicture.asset(
                  icon,
                )),
            SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  fontFamily: 'Inter',
                  color: AppColors.cyprus),
            )
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.contacts.tr(),
            style: context.textTheme.headlineLarge,
          ),
          const SizedBox(height: 8),
          if (phone.isNotEmpty) ...{
            FuelContactsCardRow(
              icon: AppIcons.phoneFill,
              value: phone,
              hint: LocaleKeys.show_phone_number.tr(),
              onTap: () {
                launchUrlString(
                  'tel:$phone',
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
            const SizedBox(height: 16),
          },
          if (website.isNotEmpty) ...{
            FuelContactsCardRow(
              icon: AppIcons.globe,
              value: website,
              hint: LocaleKeys.show_web_address.tr(),
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: website));
                context.showPopUp(
                  context,
                  PopUpStatus.success,
                  message: LocaleKeys.copied_to_clipboard.tr(),
                );
              },
            ),
            const SizedBox(height: 16),
          },
          if (email.isNotEmpty) ...{
            FuelContactsCardRow(
              icon: AppIcons.sms,
              value: email,
              hint: LocaleKeys.show_email.tr(),
              onTap: () {
                launchUrlString(
                  "mailto:$email",
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
          },
          SizedBox(height: 12),
          if (fuelDetail.telegram.isNotEmpty)
            socialMedia(
                url: fuelDetail.telegram,
                text: 'Telegram',
                icon: AppIcons.telegramIcon),
          if (fuelDetail.instagram.isNotEmpty) ...{
            SizedBox(height: 12),
            socialMedia(
                url: fuelDetail.instagram,
                text: 'Instagram',
                icon: AppIcons.instagramIcon),
          },
          if (fuelDetail.youtube.isNotEmpty) ...{
            SizedBox(height: 12),
            socialMedia(
                url: fuelDetail.youtube,
                text: 'Youtube',
                icon: AppIcons.youtubeIcon),
          }
        ],
      ),
    );
  }
}
