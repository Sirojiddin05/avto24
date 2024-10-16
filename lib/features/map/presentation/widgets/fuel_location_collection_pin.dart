import 'package:flutter/material.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_entity.dart';
import 'package:i_watt_app/features/map/domain/entities/fuel_list_entity.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_location_pin_widget.dart';

class FuelLocationCollectionPin extends StatelessWidget {
  final bool isOpen;
  final FuelListEntity fuelList;
  const FuelLocationCollectionPin({super.key, required this.fuelList, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    final needToBeDrawnList = getFuelList();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(1, (i) {
        final fuel = needToBeDrawnList[i];
        final key = fuel.keys.first;
        return Padding(
          padding: needToBeDrawnList.length - 1 != i ? const EdgeInsets.only(right: 0) : EdgeInsets.zero,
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

  List<Map<String, FuelEntity>> getFuelList() {
    final list = <Map<String, FuelEntity>>[];
    if (fuelList.petrol.price != -1) {
      list.add({'petrol': fuelList.petrol});
    }
    if (fuelList.methane.price != -1) {
      list.add({'methane': fuelList.methane});
    }
    if (fuelList.propane.price != -1) {
      list.add({'propane': fuelList.propane});
    }
    if (fuelList.diesel.price != -1) {
      list.add({'diesel': fuelList.diesel});
    }
    return list;
  }
}
