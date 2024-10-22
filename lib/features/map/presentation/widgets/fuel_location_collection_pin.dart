import 'package:flutter/material.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_location_pin_widget.dart';

class FuelLocationCollectionPin extends StatelessWidget {
  final bool isOpen;
  final List<Map<String, FuelEntity>> fuelList;
  const FuelLocationCollectionPin({super.key, required this.fuelList, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(1, (i) {
        final fuel = fuelList[i];
        final key = fuel.keys.first;
        return Padding(
          padding: fuelList.length - 1 != i ? const EdgeInsets.only(right: 0) : EdgeInsets.zero,
          child: FuelLocationPinWidget(
            fuelType: key,
            isOpen: isOpen,
            isDiscount: fuel[key]!.discount,
            isCheapest: fuel[key]!.cheapest,
            price: fuel[key]!.price.toString(),
          ),
        );
      }),
    );
  }
}
