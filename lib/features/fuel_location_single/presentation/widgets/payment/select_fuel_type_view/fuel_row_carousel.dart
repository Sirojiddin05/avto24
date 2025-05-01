import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/fuel_row_container.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FuelRowCarousel extends StatelessWidget {
  final CarouselSliderController carouselController;
  final int count;

  const FuelRowCarousel({super.key, required this.carouselController, required this.count});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FuelPaymentBloc, FuelPaymentState>(
      listenWhen: (o, n) => o.currentRow != n.currentRow,
      listener: (context, state) {
        carouselController.animateToPage(state.currentRow - 1, duration: Duration(milliseconds: 150));
      },
      builder: (context, state) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: CarouselSlider(
                carouselController: carouselController,
                options: CarouselOptions(
                  onPageChanged: (index, reason) {
                    if (reason == CarouselPageChangedReason.manual) {
                      context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(index + 1));
                    }
                  },
                  enableInfiniteScroll: true,
                  viewportFraction: .8,
                  disableCenter: true,
                  enlargeStrategy: CenterPageEnlargeStrategy.scale,
                  enlargeCenterPage: true,
                  enlargeFactor: .3,
                  initialPage: state.currentRow,
                ),
                items: List.generate(count, (index) => FuelRowContainer(count: index + 1)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: List.generate(
                count,
                (index) => Container(
                  width: 12,
                  height: 12,
                  decoration: ShapeDecoration(
                    shape: OvalBorder(),
                    color: state.currentRow == (index + 1) ? AppColors.cyprus : AppColors.cyprus.withValues(alpha: .12),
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
