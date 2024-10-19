import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/pop_up_status.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/blocs/send_contact_detail_bloc/send_contact_detail_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/contacts_card_row.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:url_launcher/url_launcher_string.dart';

class FuelContactsCard extends StatefulWidget {
  final String email;
  final String phone;
  final String website;
  final MapStationDetailEntity fuelDetail;
  const FuelContactsCard({
    super.key,
    required this.email,
    required this.phone,
    required this.website,
    required this.fuelDetail,
  });

  @override
  State<FuelContactsCard> createState() => _FuelContactsCardState();
}

class _FuelContactsCardState extends State<FuelContactsCard> {
  late SendContactDetailBloc sendContactDetailBloc;
  @override
  void initState() {
    sendContactDetailBloc = SendContactDetailBloc();
    super.initState();
  }

  void sendContact(String type) {
    sendContactDetailBloc.add(SendContactEvent(
        id: widget.fuelDetail.commonStationId,
        action: 'VISIT',
        onSuccess: () {},
        contactType: type));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sendContactDetailBloc,
      child: LocationSingleCardWrapper(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.contacts.tr(),
              style: context.textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            if (widget.phone.isNotEmpty) ...{
              FuelContactsCardRow(
                sendContactDetailBloc: sendContactDetailBloc,
                icon: AppIcons.phoneFill,
                value: widget.phone,
                hint: LocaleKeys.show_phone_number.tr(),
                onTap: () {
                  launchUrlString(
                    'tel:${widget.phone}',
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("PHONE_NUMBER");
                },
                fuelDetail: widget.fuelDetail,
                type: 'PHONE_NUMBER',
              ),
              const SizedBox(height: 16),
            },
            if (widget.website.isNotEmpty) ...{
              FuelContactsCardRow(
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: AppIcons.globe,
                value: widget.website,
                hint: LocaleKeys.show_web_address.tr(),
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: widget.website));

                  sendContact("WEBSITE");

                  context.showPopUp(
                    context,
                    PopUpStatus.success,
                    message: LocaleKeys.copied_to_clipboard.tr(),
                  );
                },
                type: 'WEBSITE',
              ),
              const SizedBox(height: 16),
            },
            if (widget.email.isNotEmpty) ...{
              FuelContactsCardRow(
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: AppIcons.sms,
                value: widget.email,
                hint: LocaleKeys.show_email.tr(),
                onTap: () {
                  launchUrlString(
                    "mailto:${widget.email}",
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("EMAIL");
                },
                type: 'EMAIL',
              ),
            },
            SizedBox(height: 12),
            if (widget.fuelDetail.telegram.isNotEmpty)
              FuelContactsCardRow(
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: AppIcons.telegramIcon,
                value: "Telegram",
                hint: 'Telegram havolasini ochish',
                onTap: () {
                  launchUrlString(
                    widget.fuelDetail.telegram,
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("TELEGRAM");
                },
                type: 'TELEGRAM',
              ),
            if (widget.fuelDetail.instagram.isNotEmpty) ...{
              SizedBox(height: 12),
              FuelContactsCardRow(
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: AppIcons.instagramIcon,
                value: "Instgram",
                hint: 'Instagram havolasini ochish',
                isColor: true,
                onTap: () {
                  launchUrlString(
                    widget.fuelDetail.instagram,
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("INSTAGRAM");
                },
                type: 'INSTAGRAM',
              ),
            },
            if (widget.fuelDetail.youtube.isNotEmpty) ...{
              SizedBox(height: 12),
              FuelContactsCardRow(
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: AppIcons.youtubeIcon,
                value: "Youtube",
                hint: 'Youtube havolasini ochish',
                onTap: () {
                  launchUrlString(
                    widget.fuelDetail.youtube,
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("YOUTUBE");
                },
                type: 'YOUTUBE',
              ),
            }
          ],
        ),
      ),
    );
  }
}
