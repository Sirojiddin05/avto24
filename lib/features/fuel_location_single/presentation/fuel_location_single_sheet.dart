import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/draggable_head.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/repository_impl/fuel_repository_impl.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_changed_fuels_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_company_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/send_fuel_price.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/send_open_closed_usecase.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/send_save_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/fuel_review_screen.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/about_station_view.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/background_image.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/header_address.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/header_tab_bar.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/header_top.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/location_body_wrapper.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/location_single_sheet_bottom_widget.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

import '../../profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';

Future<void> showFuelLocationSingle(BuildContext context, int id,
    {required String title, required String address}) async {
  await showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    builder: (ctx) {
      return MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
          BlocProvider.value(value: context.read<AuthenticationBloc>()),
          BlocProvider.value(value: context.read<AboutUsBloc>()),
          BlocProvider.value(value: context.read<LanguageBloc>()),
          BlocProvider.value(value: context.read<FuelPaymentBloc>()),
        ],
        child: AssetBundleWrapper(
          child: FuelLocationSingleSheet(
            id: id,
            title: title,
            address: address,
            // distance: location.distance,
            // midSize: false,
            // latitude: location.latitude,
            // longitude: location.longitude,
          ),
        ),
      );
    },
  );
}

class FuelLocationSingleSheet extends StatefulWidget {
  final int id;

  final String title;

  // final double avgScore;
  // final int commentCount;
  final String address;

  // final bool midSize;
  // final double distance;
  // final String latitude;
  // final String longitude;
  // final int connectorId;
  // final int stationId;

  const FuelLocationSingleSheet({
    super.key,
    // this.midSize = false,
    required this.title,
    // this.avgScore = -1,
    // this.commentCount = -1,
    required this.address,
    // this.distance = -1,
    required this.id,
    // required this.latitude,
    // required this.longitude,
    // this.connectorId = -1,
    // this.stationId = -1,
  });

  @override
  State<FuelLocationSingleSheet> createState() => _FuelLocationSingleSheetState();
}

class _FuelLocationSingleSheetState extends State<FuelLocationSingleSheet> with TickerProviderStateMixin {
  late final ValueNotifier<int> tabIndex;
  late final DraggableScrollableController draggableScrollableController;
  late final ValueNotifier<double> headerOpacity;
  late final ValueNotifier<double> dragStickTop;
  late final ValueNotifier<int> isStationsSheet;
  late final CarouselSliderController carouselController;
  late final FuelBloc fuelBloc;
  late final ReviewBloc reviewBloc;
  double stationSingleSheetHeight = 0;
  bool isOpened = false;

  @override
  void initState() {
    super.initState();
    tabIndex = ValueNotifier<int>(0);
    isStationsSheet = ValueNotifier(0);
    carouselController = CarouselSliderController();
    headerOpacity = ValueNotifier(0);
    dragStickTop = ValueNotifier(0);
    draggableScrollableController = DraggableScrollableController()..addListener(draggableListener);
    fuelBloc = FuelBloc(
      getFuelDetailUseCase: GetFuelDetailUseCase(navigatorServiceLocator<FuelLocationSingleRepositoryImpl>()),
      sendSaveUseCase: SendSaveUseCase(navigatorServiceLocator<FuelLocationSingleRepositoryImpl>()),
      sendFuelPriceUseCase: SendFuelPriceUseCase(navigatorServiceLocator<FuelLocationSingleRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
      getChangedFuelsUseCase: GetChangedFuelsUseCase(navigatorServiceLocator<FuelLocationSingleRepositoryImpl>()),
      sendOpenClosedUseCase: SendOpenClosedUseCase(navigatorServiceLocator<FuelLocationSingleRepositoryImpl>()),
    )
      ..add(GetFuelDetailsEvent(id: widget.id))
      ..add(GetChangedFuelsEvent(widget.id.toString()));
    reviewBloc = ReviewBloc();
  }

  @override
  void dispose() {
    draggableScrollableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: AppColors.solitude,
      ),
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: fuelBloc),
          BlocProvider.value(value: reviewBloc),
          BlocProvider.value(value: context.read<LanguageBloc>()),
        ],
        child: WKeyboardDismisser(
          child: Stack(
            children: [
              BlocBuilder<FuelBloc, FuelSingleState>(
                builder: (context, state) {
                  return FuelBackgroundImage(
                    headerOpacity: headerOpacity,
                    logo: state.fuelDetail.logo,
                    fuelDetail: state.fuelDetail,
                  );
                },
              ),
              ValueListenableBuilder(
                valueListenable: headerOpacity,
                builder: (context, value, child) {
                  return Positioned.fill(
                    child: (value != 1)
                        ? GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const ColoredBox(color: Colors.transparent),
                          )
                        : const SizedBox(),
                  );
                },
              ),
              Positioned.fill(
                top: MediaQueryData.fromView(View.of(context)).padding.top,
                child: DraggableScrollableSheet(
                  snap: true,
                  snapSizes: const [.7, .83, 1],
                  minChildSize: .68,
                  initialChildSize: .7,
                  controller: draggableScrollableController,
                  builder: (context, controller) {
                    return SizedBox(
                      height: context.sizeOf.height,
                      child: Stack(
                        children: [
                          FuelLocationSingleBodyWrapper(
                            child: BlocConsumer<FuelBloc, FuelSingleState>(
                              listenWhen: (o, n) => o.fuelDetailStatus != n.fuelDetailStatus,
                              listener: (context, state) {
                                if (state.fuelDetailStatus.isSuccess && state.fuelDetail.sharhId.isNotEmpty) {
                                  reviewBloc.add(GetReviewListEvent(companyId: state.fuelDetail.sharhId));
                                }
                              },
                              buildWhen: (o, n) => o.fuelDetailStatus != n.fuelDetailStatus,
                              builder: (context, state) {
                                final fuelDetail = state.fuelDetail;
                                return CustomScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  controller: controller,
                                  slivers: [
                                    SliverPersistentHeader(
                                      pinned: true,
                                      delegate: FuelLocationSingleHeaderTop(
                                        locationName: widget.title,
                                        isLoading: false,
                                      ),
                                    ),
                                    SliverPersistentHeader(
                                      delegate: FuelLocationSingleHeaderAddress(
                                        locationAddress: widget.address,
                                        fuelDetail: fuelDetail,
                                        isLoading: state.fuelDetailStatus.isInProgress,
                                      ),
                                    ),
                                    SliverPersistentHeader(
                                      pinned: true,
                                      delegate: FuelLocationSingleHeaderTabBar(
                                        fuelDetail: fuelDetail,
                                        tabIndex: tabIndex,
                                        onTab: (index) {
                                          tabIndex.value = index;
                                        },
                                      ),
                                    ),
                                    if (state.fuelDetailStatus.isInProgress) ...{
                                      SliverList.list(children: const [LocationSingleLoaderView()]),
                                    } else ...{
                                      ValueListenableBuilder<int>(
                                        valueListenable: tabIndex,
                                        builder: (BuildContext context, int value, Widget? child) {
                                          return value == 0
                                              ? SliverToBoxAdapter(
                                                  child: AboutStationView(
                                                    fuelBloc: fuelBloc,
                                                    scrollControllerChanged: scrollControllerChanged,
                                                    scrollController: null,
                                                  ),
                                                )
                                              : FuelReviewScreen(
                                                  scrollControllerChanged: scrollControllerChanged,
                                                  scrollController: controller,
                                                  fuelDetail: fuelDetail,
                                                );
                                        },
                                      ),
                                    }
                                  ],
                                );
                              },
                            ),
                          ),
                          DraggableHead(dragStickTop: dragStickTop),
                        ],
                      ),
                    );
                  },
                ),
              ),
              BlocBuilder<FuelBloc, FuelSingleState>(
                builder: (context, state) => FuelLocationSingleSheetBottomWidget(
                  fuelBloc: fuelBloc,
                  companyDetail: state.fuelDetail,
                  tabIndex: tabIndex,
                  // distance: MyFunctions.getDistanceValue(state.fuelDetail.distance),
                  distance: context.watch<LanguageBloc>().getHasDynamicValueText(
                    MyFunctions.getDistanceValue(),
                    ["${state.fuelDetail.distance}"],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void scrollControllerChanged(ScrollController controller, ScrollController sliverScrollController) {
    bool downDirection = controller.position.userScrollDirection == ScrollDirection.forward;

    if (downDirection) {
      if (draggableScrollableController.size <= 1 && draggableScrollableController.size > .83) {
        // draggableScrollableController.animateTo(.83, duration: const Duration(milliseconds: 200), curve: Curves.linear);
        sliverScrollController.animateTo(0, duration: const Duration(milliseconds: 200), curve: Curves.linear);
      } else if (draggableScrollableController.size <= .83) {
        // draggableScrollableController.animateTo(.5, duration: const Duration(milliseconds: 200), curve: Curves.linear);
        // controller.jumpTo(0);
      }
    } else {
      if (draggableScrollableController.size == 1) {
        sliverScrollController.animateTo(100, duration: const Duration(milliseconds: 200), curve: Curves.linear);
      } else if (draggableScrollableController.size < 1 && draggableScrollableController.size >= .83) {
        draggableScrollableController.animateTo(1, duration: const Duration(milliseconds: 200), curve: Curves.linear);
        controller.animateTo(0, duration: const Duration(milliseconds: 200), curve: Curves.linear);
      } else if (draggableScrollableController.size < .83) {
        draggableScrollableController.animateTo(.83, duration: const Duration(milliseconds: 200), curve: Curves.linear);
        controller.animateTo(0, duration: const Duration(milliseconds: 200), curve: Curves.linear);
      }
    }
  }

  draggableListener() {
    if (draggableScrollableController.isAttached) {
      setPos(draggableScrollableController.pixels);
      setOpacity(draggableScrollableController.pixels);
    }
  }

  setOpacity(double pixels) {
    double min = draggableScrollableController.sizeToPixels(.78);
    double max = draggableScrollableController.sizeToPixels(.83);
    double opacityPercent = (pixels - min) / (max - min);
    if (pixels < min) {
      opacityPercent = 0;
    } else if (pixels >= max) {
      opacityPercent = 1;
    }
    headerOpacity.value = opacityPercent;
  }

  setPos(double pixels) {
    double min = 415.6363636363636;
    double max = 692.7272727272727;
    double posPercent = (pixels - min) / (max - min);
    double top = 20 * posPercent;
    if (pixels < min) {
      top = 0;
    } else if (pixels >= max) {
      top = 20;
    }
    dragStickTop.value = top;
  }
}
