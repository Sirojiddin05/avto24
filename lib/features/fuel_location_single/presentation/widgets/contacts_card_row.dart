import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/send_contact_detail_bloc/send_contact_detail_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelContactsCardRow extends StatefulWidget {
  final String icon;
  final String value;
  final String hint;
  final VoidCallback onTap;
  final bool isColor;
  final FuelLocationSingleEntity fuelDetail;
  final SendContactDetailBloc sendContactDetailBloc;
  final String type;
  final String package;

  const FuelContactsCardRow({
    super.key,
    required this.icon,
    required this.value,
    required this.hint,
    required this.onTap,
    this.isColor = false,
    required this.type,
    required this.fuelDetail,
    required this.sendContactDetailBloc,
    required this.package,
  });

  @override
  State<FuelContactsCardRow> createState() => _FuelContactsCardRowState();
}

class _FuelContactsCardRowState extends State<FuelContactsCardRow> {
  bool show = false;

  void seeContact() {
    widget.sendContactDetailBloc.add(SendContactEvent(
        id: widget.fuelDetail.commonStationId, action: 'SEE', onSuccess: () {}, contactType: widget.type));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!show) setState(() => show = true);
        seeContact();
      },
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8), color: context.themedColors.solitudeToAliceBlueO4),
            child: SvgPicture.asset(
              widget.icon,
              package: widget.package,
              color: widget.isColor ? null : context.themedColors.blueBayouxToWhite,
            ),
          ),
          const SizedBox(width: 12),
          Builder(builder: (ctx) {
            if (show) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.5),
                child: SelectableText(
                  widget.value,
                  style: context.textTheme.headlineMedium!.copyWith(color: context.themedColors.cyprusToWhite),
                  onTap: widget.onTap,
                ),
              );
            }
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.aliceBlue,
              ),
              child: Text(
                widget.hint,
                style: context.textTheme.headlineSmall!.copyWith(
                  fontSize: 13,
                  color: context.themedColors.prussianBlueToWhite,
                ),
              ),
            );
          })
        ],
      ),
    );
  }
}
