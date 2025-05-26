import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_entity.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/fuel_location_pin_widget.dart';

class FuelLocationCollectionPin extends StatelessWidget {
  final bool isOpen;
  final List<Map<String, FuelEntity>> fuelList;

  const FuelLocationCollectionPin({super.key, required this.fuelList, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    final fuel = fuelList.first;
    final key = fuel.keys.first;
    return FuelLocationPinWidget(
      fuelType: key,
      isOpen: isOpen,
      isDiscount: fuel[key]!.discount,
      isCheapest: fuel[key]!.cheapest,
      price: fuel[key]!.price.toString(),
    );
  }
}
