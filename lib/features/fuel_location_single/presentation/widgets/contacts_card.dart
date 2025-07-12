import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/send_contact_detail_bloc/send_contact_detail_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/contacts_card_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher_string.dart';

class FuelContactsCard extends StatefulWidget {
  final FuelLocationSingleEntity fuelDetail;

  const FuelContactsCard({
    super.key,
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
    sendContactDetailBloc.add(SendContactEvent(id: widget.fuelDetail.commonStationId, action: 'VISIT', onSuccess: () {}, contactType: type));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sendContactDetailBloc,
      child: LocationSingleCardWrapper(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.localize(NavigatorLocaleKeys.contacts),
              style: context.textTheme.headlineLarge,
            ),
            if (widget.fuelDetail.phone.isNotEmpty) ...{
              const SizedBox(height: 8),
              FuelContactsCardRow(
                package: AppConstants.packageImage,
                sendContactDetailBloc: sendContactDetailBloc,
                icon: PackageIcons.phoneFill,
                value: widget.fuelDetail.phone,
                hint: context.localize(NavigatorLocaleKeys.show_phone_number),
                onTap: () {
                  launchUrlString(
                    'tel:${widget.fuelDetail.phone}',
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("PHONE_NUMBER");
                },
                fuelDetail: widget.fuelDetail,
                type: 'PHONE_NUMBER',
              ),
            },
            if (widget.fuelDetail.website.isNotEmpty) ...{
              const SizedBox(height: 16),
              FuelContactsCardRow(
                package: AppConstants.packageImage,
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: PackageIcons.globe,
                value: widget.fuelDetail.website,
                hint: context.localize(NavigatorLocaleKeys.show_web_address),
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: widget.fuelDetail.website));
                  sendContact("WEBSITE");
                  context.showPopUp(
                    context,
                    PopUpStatus.success,
                    message: context.readLocalize(NavigatorLocaleKeys.copied_to_clipboard),
                  );
                },
                type: 'WEBSITE',
              ),
            },
            if (widget.fuelDetail.email.isNotEmpty) ...{
              const SizedBox(height: 16),
              FuelContactsCardRow(
                package: AppConstants.packageImage,
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: PackageIcons.sms,
                value: widget.fuelDetail.email,
                hint: context.localize(NavigatorLocaleKeys.show_email),
                onTap: () {
                  launchUrlString(
                    "mailto:${widget.fuelDetail.email}",
                    mode: LaunchMode.externalApplication,
                  );
                  sendContact("EMAIL");
                },
                type: 'EMAIL',
              ),
            },
            if (widget.fuelDetail.telegram.isNotEmpty) ...{
              const SizedBox(height: 16),
              FuelContactsCardRow(
                package: AppConstants.packageImage,
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: PackageIcons.telegramIcon,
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
            },
            if (widget.fuelDetail.instagram.isNotEmpty) ...{
              const SizedBox(height: 16),
              FuelContactsCardRow(
                package: AppConstants.packageImage,
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: PackageIcons.instagramIcon,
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
              const SizedBox(height: 16),
              FuelContactsCardRow(
                package: AppConstants.packageImage,
                sendContactDetailBloc: sendContactDetailBloc,
                fuelDetail: widget.fuelDetail,
                icon: PackageIcons.youtubeIcon,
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
            },
          ],
        ),
      ),
    );
  }
}
