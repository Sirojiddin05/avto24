import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/fuel_row_carousel.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/fuel_station_row_footer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class SelectFuelTypeView extends StatefulWidget {
  final VoidCallback onNext;

  const SelectFuelTypeView({super.key, required this.onNext});

  @override
  State<SelectFuelTypeView> createState() => _SelectFuelTypeViewState();
}

class _SelectFuelTypeViewState extends State<SelectFuelTypeView> {
  late final CarouselSliderController carouselController;

  @override
  void initState() {
    super.initState();
    carouselController = CarouselSliderController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                SizedBox(height: (context.sizeOf.width * .16)),
                SizedBox(
                  height: context.sizeOf.height * .5,
                  child: FuelRowCarousel(carouselController: carouselController),
                ),
                BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
                  builder: (context, state) {
                    return WButton(
                      width: context.sizeOf.width * .6,
                      borderRadius: 12,
                      margin: EdgeInsets.only(top: 32),
                      isDisabled: state.currentColumn == -1 || state.currentFuelType == -1,
                      onTap: widget.onNext,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(context.localize(NavigatorLocaleKeys.next)),
                          const SizedBox(width: 4),
                          AssetBundleWrapper(
                              child: SvgPicture.asset(
                            AppIcons.arrowRight,
                            width: 20,
                            height: 20,
                            colorFilter: ColorFilter.mode(
                              state.currentColumn == -1 || state.currentFuelType == -1
                                  ? AppColors.geyser
                                  : AppColors.white,
                              BlendMode.srcIn,
                            ),
                          )),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          FuelStationRowFooter(onChanged: ({int? index, bool? next}) {
            if (index != null) {
              carouselController.animateToPage(index);
              return;
            }
            if (next!) {
              carouselController.nextPage();
            } else {
              carouselController.previousPage();
            }
          }),
        ],
      ),
    );
  }
}
