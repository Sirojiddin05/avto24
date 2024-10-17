import 'package:carousel_slider/carousel_controller.dart' as slider_controller;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/charge_location_single/data/repository_imlp/charge_location_single_repository_impl.dart';
import 'package:i_watt_app/features/charge_location_single/domain/usecases/get_charge_location_single_usecase.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/background_image.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/charging_stations_sheet.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/draggable_head.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/facilities_sheet.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/header_address.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/header_tab_bar.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/header_top.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_body_wrapper.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_sheet_bottom_widget.dart';
import 'package:i_watt_app/features/common/data/repositories_impl/socket_repository_impl.dart';
import 'package:i_watt_app/features/common/domain/usecases/connector_status_stream_usecase.dart';
import 'package:i_watt_app/features/common/presentation/blocs/present_bottom_sheet/present_bottom_sheet_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/present_back_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/review_screen.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/about_station_view.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/background_image.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/facilities_sheet.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/header_address.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/header_tab_bar.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/header_top.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/location_body_wrapper.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/location_single_sheet_bottom_widget.dart';
import 'package:i_watt_app/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:i_watt_app/service_locator.dart';

Future<void> showFuelLocationSingle(BuildContext context, int id) async {
  await showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    builder: (ctx) {
      return FuelLocationSingleSheet(
        // title: '${location.vendor.name} "${location.locationName}"',
        // address: location.address,
        // distance: location.distance,
        // midSize: false,
        id: id,
        // latitude: location.latitude,
        // longitude: location.longitude,
      );
    },
  );
}

class FuelLocationSingleSheet extends StatefulWidget {
  // final String title;
  // final double avgScore;
  // final int commentCount;
  // final String address;
  // final bool midSize;
  // final double distance;
  final int id;
  // final String latitude;
  // final String longitude;
  // final int connectorId;
  // final int stationId;

  const FuelLocationSingleSheet({
    super.key,
    // this.midSize = false,
    // required this.title,
    // this.avgScore = -1,
    // this.commentCount = -1,
    // required this.address,
    // this.distance = -1,
    required this.id,
    // required this.latitude,
    // required this.longitude,
    // this.connectorId = -1,
    // this.stationId = -1,
  });

  @override
  State<FuelLocationSingleSheet> createState() =>
      _FuelLocationSingleSheetState();
}

class _FuelLocationSingleSheetState extends State<FuelLocationSingleSheet>
    with TickerProviderStateMixin {
  late final TabController tabController;
  late final DraggableScrollableController draggableScrollableController;
  late final ValueNotifier<double> headerOpacity;
  late final ValueNotifier<double> dragStickTop;
  // late final ChargeLocationSingleBloc chargeLocationSingleBloc;
  late final FuelBloc fuelBloc;
  late final AnimationController animationController;
  late final Animation<double> animation;
  late final ValueNotifier<int> isStationsSheet;
  late final slider_controller.CarouselController carouselController;
  double stationSingleSheetHeight = 0;
  bool isOpened = false;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    isStationsSheet = ValueNotifier(0);
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
      reverseDuration: const Duration(milliseconds: 400),
    )..addStatusListener(
        (status) {
          if (status == AnimationStatus.completed) {
            context
                .read<PresentBottomSheetBloc>()
                .add(ShowPresentBottomSheet(isPresented: true));
          } else if (status == AnimationStatus.dismissed) {
            context
                .read<PresentBottomSheetBloc>()
                .add(ShowPresentBottomSheet(isPresented: false));
          }
        },
      );
    carouselController = slider_controller.CarouselController();
    animation =
        CurvedAnimation(parent: animationController, curve: Curves.decelerate);
    headerOpacity = ValueNotifier(0);
    dragStickTop = ValueNotifier(0);
    draggableScrollableController = DraggableScrollableController()
      ..addListener(draggableListener);
    fuelBloc = FuelBloc()
      ..add(GetFuelDetailsEvent(onSuccess: () {}, id: widget.id));
    // chargeLocationSingleBloc = ChargeLocationSingleBloc(
    //   getChargeLocationSingleUseCase: GetChargeLocationSingleUseCase(
    //     serviceLocator<ChargeLocationSingleRepositoryImpl>(),
    //   ),
    //   connectorStatusStreamUseCase: ConnectorStatusStreamUseCase(
    //     serviceLocator<SocketRepositoryImpl>(),
    //   ),
    //   saveStreamUseCase: SaveUnSaveStreamUseCase(
    //     serviceLocator<ChargeLocationsRepositoryImpl>(),
    //   ),
    //   latitude: widget.latitude,
    //   longitude: widget.longitude,
    // )..add(GetLocationSingle(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    // final paddingTop = Platform.isAndroid ? MediaQueryData.fromView(View.of(context)).padding.top : context.padding.top + 8;
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: context.themedColors.whiteToCyprus,
      ),
      child: BlocProvider(
        create: (ctx) => fuelBloc,
        child: AnimatedBuilder(
          animation: animationController,
          builder: (context, child) {
            double scaleAnimation = 1 - (animationController.value * .1);
            final h = context.sizeOf.height - context.padding.top - 8;
            double transformY =
                context.sizeOf.height - (h * animationController.value);
            double transformY2 = animationController.value;
            double borderRadius = 12 * animationController.value;
            return PopScope(
              onPopInvoked: (isTrue) {
                if (animationController.isCompleted) {
                  onToggled();
                }
              },
              canPop: animationController.isDismissed,
              child: Stack(
                children: [
                  PresentSheetBackPageWrapper(
                    transformY2: transformY2,
                    scaleAnimation: scaleAnimation,
                    borderRadius: borderRadius,
                    child: child ?? const SizedBox.shrink(),
                  ),
                  ValueListenableBuilder(
                    valueListenable: isStationsSheet,
                    builder: (ctx, val, child) {
                      return Transform.translate(
                        offset: Offset(0, transformY),
                        child: GestureDetector(
                          onVerticalDragStart: _onDragStart,
                          onVerticalDragUpdate: _onDragUpdate,
                          onVerticalDragEnd: _onDragEnd,
                          child: val == 1
                              ? child
                              : FuelFacilitiesSheet(
                                  onClose: () {
                                    onToggled();
                                  },
                                ),
                        ),
                      );
                    },
                    child: StationSingleSheet(
                      carouselController: carouselController,
                      onClose: onToggled,
                    ),
                  )
                ],
              ),
            );
          },
          child: WKeyboardDismisser(
            child: Stack(children: [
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
                  snapSizes: const [.5, .83, 1],
                  minChildSize: .48,
                  initialChildSize: .5,
                  controller: draggableScrollableController,
                  builder: (context, controller) {
                    return SizedBox(
                      height: context.sizeOf.height,
                      child: NotificationListener(
                        onNotification:
                            (OverscrollIndicatorNotification notification) {
                          notification.disallowIndicator();
                          return false;
                        },
                        child: Stack(
                          children: [
                            FuelLocationSingleBodyWrapper(
                              child: BlocBuilder<FuelBloc, FuelSingleState>(
                                buildWhen: (o, n) =>
                                    o.fuelDetailStatus != n.fuelDetailStatus,
                                builder: (context, state) {
                                  final fuelDetail = state.fuelDetail;
                                  return CustomScrollView(
                                    physics: const BouncingScrollPhysics(),
                                    controller: controller,
                                    slivers: [
                                      SliverPersistentHeader(
                                        pinned: true,
                                        delegate: FuelLocationSingleHeaderTop(
                                          locationName: fuelDetail.name,
                                        ),
                                      ),
                                      SliverPersistentHeader(
                                        delegate:
                                            FuelLocationSingleHeaderAddress(
                                                locationAddress:
                                                    fuelDetail.address,
                                                fuelDetail: fuelDetail),
                                      ),
                                      SliverPersistentHeader(
                                        pinned: true,
                                        delegate:
                                            FuelLocationSingleHeaderTabBar(
                                                fuelDetail: fuelDetail,
                                                tabController: tabController),
                                      ),
                                      SliverFillRemaining(
                                        child: TabBarView(
                                          controller: tabController,
                                          children: [
                                            AboutStationView(
                                              onToggled: onToggled,
                                              fuelBloc: fuelBloc,
                                              scrollControllerChanged:
                                                  scrollControllerChanged,
                                              scrollController: controller,
                                            ),
                                            ReviewScreen(
                                              scrollControllerChanged:
                                                  scrollControllerChanged,
                                              scrollController: controller,
                                              fuelDetail: fuelDetail,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            DraggableHead(dragStickTop: dragStickTop)
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              BlocBuilder<FuelBloc, FuelSingleState>(
                builder: (context, state) => state.fuelDetailStatus.isSuccess
                    ? FuelLocationSingleSheetBottomWidget(
                        fuelBloc: fuelBloc,
                        companyDetail: state.fuelDetail,
                        tabController: tabController,
                        distance: MyFunctions.getDistanceValue(
                            state.fuelDetail.distance),
                        onChargeTap: () {
                          isStationsSheet.value = 1;
                          context
                              .read<PresentBottomSheetBloc>()
                              .add(ShowPresentBottomSheet(isPresented: true));
                          onToggled();
                        },
                      )
                    : SizedBox(),
              )
            ]),
          ),
        ),
      ),
    );
  }

  void scrollControllerChanged(
      ScrollController controller, ScrollController sliverScrollController) {
    bool downDirection =
        controller.position.userScrollDirection == ScrollDirection.forward;

    if (downDirection) {
      if (draggableScrollableController.size <= 1 &&
          draggableScrollableController.size > .83) {
        // draggableScrollableController.animateTo(.83, duration: const Duration(milliseconds: 200), curve: Curves.linear);
        sliverScrollController.animateTo(0,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
      } else if (draggableScrollableController.size <= .83) {
        // draggableScrollableController.animateTo(.5, duration: const Duration(milliseconds: 200), curve: Curves.linear);
        // controller.jumpTo(0);
      }
    } else {
      if (draggableScrollableController.size == 1) {
        sliverScrollController.animateTo(100,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
      } else if (draggableScrollableController.size < 1 &&
          draggableScrollableController.size >= .83) {
        draggableScrollableController.animateTo(1,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
        controller.animateTo(0,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
      } else if (draggableScrollableController.size < .83) {
        draggableScrollableController.animateTo(.83,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
        controller.animateTo(0,
            duration: const Duration(milliseconds: 200), curve: Curves.linear);
      }
    }

    // if (scrollController.offset > 300) {
    //   wScroll();
    //   if (controller.offset <= 0) {
    //     scrollController.animateTo(controller.offset,
    //         duration: const Duration(milliseconds: 100), curve: Curves.linear);
    //     // wScroll();
    //   }
    // } else {
    // if (draggableScrollableController.size < .83 &&
    //     controller.offset < draggableScrollableController.sizeToPixels(.83)) {
    //   draggableScrollableController.animateTo(.83, duration: const Duration(milliseconds: 100), curve: Curves.linear);
    //   // } else
    //   // controller.jumpTo(0);
    // } else if (draggableScrollableController.size > .83 &&
    //     controller.offset > draggableScrollableController.sizeToPixels(.83)) {
    //   draggableScrollableController.animateTo(.83, duration: const Duration(milliseconds: 100), curve: Curves.linear);
    // } else if (draggableScrollableController.size == .83 &&
    //     controller.offset > draggableScrollableController.sizeToPixels(1)) {
    //   draggableScrollableController.animateTo(.83, duration: const Duration(milliseconds: 100), curve: Curves.linear);
    // }
    // }
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  onToggled() async {
    if (animationController.isDismissed) {
      animationController.forward();
    } else {
      animationController.reverse();
    }
  }

  bool _canBeDragged = false;

  void _onDragStart(DragStartDetails details) {
    bool isDragOpenFromLeft = animationController.isDismissed &&
        details.globalPosition.dy < stationSingleSheetHeight;
    bool isDragCloseFromRight = animationController.isCompleted &&
        details.globalPosition.dy >
            context.sizeOf.height - stationSingleSheetHeight;
    _canBeDragged = isDragOpenFromLeft || isDragCloseFromRight;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    if (_canBeDragged) {
      double delta = details.primaryDelta! / (context.sizeOf.height * .5);
      animationController.value -= delta;
    }
  }

  void _onDragEnd(DragEndDetails details) {
    if (animationController.isDismissed || animationController.isCompleted) {
      return;
    }
    if (details.velocity.pixelsPerSecond.dy >= 365.0) {
      animationController.fling(velocity: -1);
    } else if (details.velocity.pixelsPerSecond.dy <= -365.0) {
      animationController.fling(velocity: 1);
    } else if (animationController.value < 0.7) {
      // close();
      animationController.reverse();
    } else {
      animationController.forward();
      // open();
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
