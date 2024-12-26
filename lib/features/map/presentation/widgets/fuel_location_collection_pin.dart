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
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 0),
            color: AppColors.cyprus.withOpacity(.08),
          ),
        ],
      ),
      child: Stack(
        children: [
          SizedBox(
            height: 72,
            width: 22 * (fuelList.length + 1).toDouble(),
          ),
          ...List.generate(
            fuelList.length,
            (i) {
              final index = fuelList.length - 1 - i;
              final fuel = fuelList[index];
              final key = fuel.keys.first;
              return Positioned(
                right: i * 22,
                bottom: 0,
                child: FuelLocationPinWidget(
                    fuelType: key,
                    isOpen: isOpen,
                    isDiscount: fuel[key]!.discount,
                    isCheapest: fuel[key]!.cheapest,
                    price: i == 0 ? fuelList.first[fuelList.first.keys.first]!.price.toString() : ''),
              );
            },
          ),
        ],
      ),
    );
  }
}
