import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/pop_up_status.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/info_container.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/fuel_price_card.dart';

class SendFuelPriceBottomSheet extends StatefulWidget {
  final MapStationDetailEntity fuelDetail;
  final FuelBloc fuelBloc;

  const SendFuelPriceBottomSheet(
      {super.key, required this.fuelDetail, required this.fuelBloc});

  @override
  State<SendFuelPriceBottomSheet> createState() =>
      _SendFuelPriceBottomSheetState();
}

class _SendFuelPriceBottomSheetState extends State<SendFuelPriceBottomSheet> {
  final List<TextEditingController> _fuelControllers = [];
  final List<bool?> _availabilityStatuses = [];
  late final List<int> _originalPrices;
  late final List<bool?> _originalAvailabilityStatuses;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _originalPrices = [];
    _originalAvailabilityStatuses = [];

    widget.fuelDetail.fuels.forEach((fuel) {
      _fuelControllers.add(TextEditingController(text: fuel.price.toString()));
      _availabilityStatuses.add(null);
      _originalPrices.add(fuel.price);
      _originalAvailabilityStatuses.add(null);
    });
  }

  @override
  void dispose() {
    _fuelControllers.forEach((controller) => controller.dispose());
    super.dispose();
  }

  void checkForChanges() {
    bool hasChanges = false;
    for (int index = 0; index < widget.fuelDetail.fuels.length; index++) {
      final originalFuel = widget.fuelDetail.fuels[index];
      final newPrice = int.tryParse(_fuelControllers[index].text) ?? 0;
      final newAvailability = _availabilityStatuses[index];

      if (originalFuel.price != newPrice || newAvailability != null) {
        hasChanges = true;
        break;
      }
    }
    setState(() {
      _hasChanges = hasChanges;
    });
  }

  void sendFuelPrice() {
    List<Map<String, dynamic>> changedFuels = [];
    for (int index = 0; index < widget.fuelDetail.fuels.length; index++) {
      final originalFuel = widget.fuelDetail.fuels[index];
      final newPrice = int.tryParse(_fuelControllers[index].text) ?? 0;
      final newAvailability = _availabilityStatuses[index];

      if (originalFuel.price != newPrice || newAvailability != null) {
        changedFuels.add({
          "fuel": originalFuel.id,
          "available": newAvailability,
          "price": newPrice,
        });
      }
    }

    if (changedFuels.isNotEmpty) {
      widget.fuelBloc.add(SendFuelPriceEvent(
        id: widget.fuelDetail.id,
        fuels: changedFuels,
        onSuccess: () {
          for (int index = 0; index < widget.fuelDetail.fuels.length; index++) {
            _fuelControllers[index].text = _originalPrices[index].toString();
            _availabilityStatuses[index] = _originalAvailabilityStatuses[index];
          }
          // Show success popup
          context.showPopUp(context, PopUpStatus.success,
              message: 'Fuel has been sent');
          Navigator.pop(context);
        },
      ));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.white,
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(AppIcons.closeBoldGrey, color: Colors.white),
                  Text("Yoqilg‘i narxini yuborish",
                      style: context.textTheme.displayMedium),
                  GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(AppIcons.closeBoldGrey))
                ],
              ),
              SizedBox(height: 16),
              Divider(
                  color: context.theme.dividerColor, height: 0, thickness: 1),
              InfoContainer(
                infoText:
                    "Siz ushbu narxlarni yuborganligingiz haqida hech kimga aytmaymiz. Ma’lumotlaringiz sir saqlanadi.",
                color: AppColors.geyser.withOpacity(0.32),
                iconColor: AppColors.grey,
                margin: EdgeInsets.fromLTRB(0, 16, 0, 28),
              ),
              Expanded(
                child: ListView.separated(
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (_, index) => FuelPriceCard(
                    fuelsEntity: widget.fuelDetail.fuels[index],
                    fuelController: _fuelControllers[index],
                    isSelected: _availabilityStatuses[index],
                    onAvailabilityChanged: (bool? isAvailable) {
                      setState(() {
                        _availabilityStatuses[index] = isAvailable;
                        checkForChanges(); // Check for changes whenever availability changes
                      });
                    },
                  ),
                  separatorBuilder: (_, __) => SizedBox(height: 16),
                  itemCount: widget.fuelDetail.fuels.length,
                ),
              ),
              WButton(
                margin: EdgeInsets.fromLTRB(0, 8, 0, context.padding.bottom),
                onTap: _hasChanges ? sendFuelPrice : () {},
                text: "Yuborish",
                isDisabled: !_hasChanges,
              ),
            ],
          ),
        ),
      );
}
