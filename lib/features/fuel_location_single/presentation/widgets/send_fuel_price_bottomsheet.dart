import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/info_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/fuel_price_card.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class SendFuelPriceBottomSheet extends StatefulWidget {
  final FuelLocationSingleEntity fuelDetail;
  final FuelBloc fuelBloc;
  final int stationId;
  final List<ChangedFuelDataEntity> changedFuels;

  const SendFuelPriceBottomSheet({
    super.key,
    required this.fuelDetail,
    required this.fuelBloc,
    required this.changedFuels,
    required this.stationId,
  });

  @override
  State<SendFuelPriceBottomSheet> createState() => _SendFuelPriceBottomSheetState();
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
    for (var fuel in widget.fuelDetail.fuels) {
      if (widget.changedFuels.any((e) => e.fuel == fuel.id)) {
        final changedFuel = widget.changedFuels.firstWhere((e) => e.fuel == fuel.id);
        _fuelControllers.add(TextEditingController(text: changedFuel.price.toString()));
        _availabilityStatuses.add(changedFuel.available);
        _originalPrices.add(changedFuel.price);
        _originalAvailabilityStatuses.add(changedFuel.available);
      } else {
        _fuelControllers.add(TextEditingController(text: fuel.price.toString()));
        _availabilityStatuses.add(null);
        _originalPrices.add(fuel.price);
        _originalAvailabilityStatuses.add(null);
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _fuelControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void checkForChanges() {
    bool hasChanges = false;
    for (int index = 0; index < widget.fuelDetail.fuels.length; index++) {
      final originalFuel = _originalPrices[index];
      final newPrice = int.tryParse(_fuelControllers[index].text) ?? 0;
      final newAvailability = _availabilityStatuses[index];

      if (originalFuel != newPrice || newAvailability != _originalAvailabilityStatuses[index]) {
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
          context.showPopUp(context, PopUpStatus.success, message: context.localize(NavigatorLocaleKeys.fuel_has_been_sent));
          widget.fuelBloc.add(GetFuelDetailsEvent(id: widget.stationId));
          widget.fuelBloc.add(GetChangedFuelsEvent(widget.stationId.toString()));
          Navigator.pop(context);
        },
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(AppIcons.closeBoldGrey, color: Colors.white),
                  Text(context.localize(NavigatorLocaleKeys.send_fuel_price), style: context.textTheme.displayMedium),
                  GestureDetector(onTap: () => Navigator.pop(context), child: SvgPicture.asset(AppIcons.closeBoldGrey))
                ],
              ),
              const SizedBox(height: 16),
              Divider(color: context.theme.dividerColor, height: 0, thickness: 1),
              InfoContainer(
                infoText: context.localize(NavigatorLocaleKeys.fuel_info_text),
                color: AppColors.geyser.withOpacity(0.32),
                iconColor: AppColors.grey,
                margin: const EdgeInsets.fromLTRB(0, 16, 0, 28),
              ),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (_, index) => FuelPriceCard(
                    changedFuels: widget.changedFuels,
                    fuelsEntity: widget.fuelDetail.fuels[index],
                    fuelController: _fuelControllers[index],
                    isSelected: _availabilityStatuses[index],
                    yourReportsEntity: widget.fuelDetail.yourReports
                        .where((element) => element.fuel == widget.fuelDetail.fuels[index].id)
                        .toList(),
                    onAvailabilityChanged: (bool? isAvailable) {
                      setState(() {
                        _availabilityStatuses[index] = isAvailable;
                        checkForChanges(); // Check for changes whenever availability changes
                      });
                    },
                    onValueChanged: (String value) {
                      checkForChanges();
                    },
                  ),
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemCount: widget.fuelDetail.fuels.length,
                ),
              ),
              WButton(
                margin: EdgeInsets.fromLTRB(0, 8, 0, context.padding.bottom),
                onTap: _hasChanges ? sendFuelPrice : () {},
                text: context.localize(NavigatorLocaleKeys.send),
                isDisabled: !_hasChanges,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
