import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/fuel_row_container.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FuelRowCarousel extends StatelessWidget {
  final CarouselSliderController carouselController;

  const FuelRowCarousel({super.key, required this.carouselController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
      builder: (context, state) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: state.stationColumns.length > 1
                  ? CarouselSlider(
                      carouselController: carouselController,
                      options: CarouselOptions(
                        onPageChanged: (index, reason) {
                          if (reason == CarouselPageChangedReason.controller ||
                              reason == CarouselPageChangedReason.manual) {
                            context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(state.stationColumns[index].id));
                          }
                        },
                        enableInfiniteScroll: true,
                        viewportFraction: .8,
                        disableCenter: true,
                        enlargeStrategy: CenterPageEnlargeStrategy.scale,
                        enlargeCenterPage: true,
                        enlargeFactor: .3,
                        initialPage: state.currentColumn,
                      ),
                      items: List.generate(state.stationColumns.length,
                          (index) => FuelRowContainer(entity: state.stationColumns[index])),
                    )
                  : FractionallySizedBox(
                      widthFactor: .8,
                      child: FuelRowContainer(entity: state.stationColumns.first),
                    ),
            ),
            if (state.stationColumns.length > 1)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6,
                children: List.generate(
                  state.stationColumns.length,
                  (index) => Container(
                    width: 12,
                    height: 12,
                    decoration: ShapeDecoration(
                      shape: OvalBorder(),
                      color: state.currentColumn == state.stationColumns[index].id
                          ? AppColors.cyprus
                          : AppColors.cyprus.withValues(alpha: .12),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
