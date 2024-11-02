import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/charge_location_single/data/repository_imlp/charge_location_single_repository_impl.dart';
import 'package:i_watt_app/features/charge_location_single/domain/usecases/get_charge_location_single_usecase.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/charger_review_screen.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/background_image.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/charging_points_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/charging_stations_sheet.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/contacts_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/draggable_head.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/facilities_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/facilities_sheet.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/header_address.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/header_tab_bar.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/header_top.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/integrated_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_body_wrapper.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_sheet_bottom_widget.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/min_balance_card.dart';
import 'package:i_watt_app/features/common/data/repositories_impl/socket_repository_impl.dart';
import 'package:i_watt_app/features/common/domain/usecases/connector_status_stream_usecase.dart';
import 'package:i_watt_app/features/common/presentation/blocs/present_bottom_sheet/present_bottom_sheet_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/is_my_company_component.dart';
import 'package:i_watt_app/features/common/presentation/widgets/last_activity_station_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/present_back_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:i_watt_app/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:i_watt_app/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:i_watt_app/service_locator.dart';

Future<void> showChargeLocationSingle(
  BuildContext context, {
  required int id,
  required String title,
  required String address,
  required double latitude,
  required double longitude,
}) async {
  await showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    builder: (ctx) {
      return ChargeLocationSingleSheet(
        id: id,
        title: title,
        address: address,
        midSize: false,
        latitude: latitude,
        longitude: longitude,
      );
    },
  );
}

class ChargeLocationSingleSheet extends StatefulWidget {
  final String title;
  final double avgScore;
  final int commentCount;
  final String address;
  final bool midSize;
  final int id;
  final double latitude;
  final double longitude;
  final int connectorId;
  final int stationId;

  const ChargeLocationSingleSheet({
    super.key,
    this.midSize = false,
    required this.title,
    this.avgScore = -1,
    this.commentCount = -1,
    required this.address,
    required this.id,
    required this.latitude,
    required this.longitude,
    this.connectorId = -1,
    this.stationId = -1,
  });

  @override
  State<ChargeLocationSingleSheet> createState() => _ChargeLocationSingleSheetState();
}

class _ChargeLocationSingleSheetState extends State<ChargeLocationSingleSheet> with TickerProviderStateMixin {
  late final TabController tabController;
  late final DraggableScrollableController draggableScrollableController;
  late final ValueNotifier<double> headerOpacity;
  late final ValueNotifier<double> dragStickTop;
  late final ChargeLocationSingleBloc chargeLocationSingleBloc;
  late final AnimationController animationController;
  late final Animation<double> animation;
  late final ValueNotifier<int> isStationsSheet;
  late final CarouselSliderController carouselController;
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
            context.read<PresentBottomSheetBloc>().add(ShowPresentBottomSheet(isPresented: true));
          } else if (status == AnimationStatus.dismissed) {
            context.read<PresentBottomSheetBloc>().add(ShowPresentBottomSheet(isPresented: false));
          }
        },
      );
    carouselController = CarouselSliderController();
    animation = CurvedAnimation(parent: animationController, curve: Curves.decelerate);
    headerOpacity = ValueNotifier(widget.midSize ? 1 : 0);
    dragStickTop = ValueNotifier(widget.midSize ? 20 : 0);
    draggableScrollableController = DraggableScrollableController()..addListener(draggableListener);
    chargeLocationSingleBloc = ChargeLocationSingleBloc(
      getChargeLocationSingleUseCase: GetChargeLocationSingleUseCase(
        serviceLocator<ChargeLocationSingleRepositoryImpl>(),
      ),
      connectorStatusStreamUseCase: ConnectorStatusStreamUseCase(
        serviceLocator<SocketRepositoryImpl>(),
      ),
      saveStreamUseCase: SaveUnSaveStreamUseCase(
        serviceLocator<LocationsRepositoryImpl>(),
      ),
      latitude: widget.latitude,
      longitude: widget.longitude,
    )..add(GetLocationSingle(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    // final paddingTop = Platform.isAndroid ? MediaQueryData.fromView(View.of(context)).padding.top : context.padding.top + 8;
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: context.themedColors.whiteToCyprus,
      ),
      child: BlocProvider(
        create: (ctx) => chargeLocationSingleBloc,
        child: BlocListener<ChargeLocationSingleBloc, ChargeLocationSingleState>(
          listenWhen: (o, n) => o.selectedStationIndex != n.selectedStationIndex,
          listener: (context, state) {
            carouselController.animateToPage(state.selectedStationIndex);
          },
          child: AnimatedBuilder(
            animation: animationController,
            builder: (context, child) {
              double scaleAnimation = 1 - (animationController.value * .1);
              final h = context.sizeOf.height - context.padding.top - 8;
              double transformY = context.sizeOf.height - (h * animationController.value);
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
                                : FacilitiesSheet(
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
              child: Stack(
                children: [
                  BlocBuilder<ChargeLocationSingleBloc, ChargeLocationSingleState>(
                    builder: (context, state) {
                      return BackgroundImage(
                        headerOpacity: headerOpacity,
                        logo: state.location.vendor.logo,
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
                      initialChildSize: widget.midSize ? .83 : .5,
                      controller: draggableScrollableController,
                      builder: (context, controller) {
                        return SizedBox(
                          height: context.sizeOf.height,
                          child: NotificationListener(
                            onNotification: (OverscrollIndicatorNotification notification) {
                              notification.disallowIndicator();
                              return false;
                            },
                            child: Stack(
                              children: [
                                LocationSingleBodyWrapper(
                                  child: BlocConsumer<ChargeLocationSingleBloc, ChargeLocationSingleState>(
                                    listenWhen: (o, n) => o.getSingleStatus != n.getSingleStatus,
                                    listener: (context, state) {
                                      if (state.getSingleStatus.isSuccess &&
                                          widget.connectorId != -1 &&
                                          widget.stationId != -1 &&
                                          widget.id != -1 &&
                                          !isOpened) {
                                        isOpened = true;
                                        context
                                            .read<ChargeLocationSingleBloc>()
                                            .add(ChangeSelectedStationIndexByConnectorId(widget.connectorId));
                                        isStationsSheet.value = 1;
                                        onToggled();
                                      }
                                    },
                                    buildWhen: (o, n) => o.getSingleStatus != n.getSingleStatus,
                                    builder: (context, state) {
                                      final location = state.location;
                                      final vendor = location.vendor;
                                      final chargers = location.chargers;
                                      final facilities = location.facilities;
                                      return CustomScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        controller: controller,
                                        slivers: [
                                          SliverPersistentHeader(
                                            pinned: true,
                                            delegate: LocationSingleHeaderTop(
                                              locationName: widget.title.replaceAll('"', '').replaceAll(' ', '').isEmpty
                                                  ? '${location.vendor.name} "${location.name}"'
                                                  : widget.title,
                                            ),
                                          ),
                                          SliverPersistentHeader(
                                            delegate: LocationSingleHeaderAddress(
                                              locationAddress:
                                                  widget.address.isEmpty ? location.address : widget.address,
                                              distance: location.distance == -1
                                                  ? ''
                                                  : MyFunctions.getDistanceValue(location.distance),
                                            ),
                                          ),
                                          SliverPersistentHeader(
                                            pinned: true,
                                            delegate: ChargerLocationSingleHeaderTabBar(
                                              chargerDetail: state.location,
                                              tabController: tabController,
                                            ),
                                          ),
                                          SliverFillRemaining(
                                            child: TabBarView(
                                              controller: tabController,
                                              children: [
                                                ListView(
                                                  children: [
                                                    if (state.getSingleStatus.isSuccess) ...{
                                                      if (vendor.integrated) ...{
                                                        const IntegratedCard(),
                                                      },
                                                      if (vendor.minimumBalance.isNotEmpty) ...{
                                                        MinBalanceCard(minBalance: vendor.minimumBalance),
                                                      },
                                                      ConnectorsCard(
                                                        chargers: chargers,
                                                        onTap: () {
                                                          isStationsSheet.value = 1;
                                                          context
                                                              .read<PresentBottomSheetBloc>()
                                                              .add(ShowPresentBottomSheet(isPresented: true));
                                                          onToggled();
                                                        },
                                                        isIntegrated: vendor.integrated,
                                                        locationName: '${location.vendor.name} "${location.name}"',
                                                        locationAddress: location.address,
                                                        distance: location.distance.toString(),
                                                        vendorLogo: state.location.vendor.logo,
                                                        vendorName: state.location.vendor.name,
                                                        organizationName: state.location.vendor.organizationName,
                                                        appStoreUrl: state.location.vendor.appStoreUrl,
                                                        playMarketUrl: state.location.vendor.playMarketUrl,
                                                        appName: state.location.vendor.appName,
                                                      ),
                                                      if (facilities.isNotEmpty) ...{
                                                        FacilitiesCard(
                                                          facilities: facilities,
                                                          onAll: () {
                                                            isStationsSheet.value = 2;
                                                            context
                                                                .read<PresentBottomSheetBloc>()
                                                                .add(ShowPresentBottomSheet(isPresented: true));
                                                            onToggled();
                                                            //
                                                          },
                                                        ),
                                                      },
                                                      if (vendor.name.isNotEmpty ||
                                                          vendor.phone.isNotEmpty ||
                                                          vendor.website.isNotEmpty ||
                                                          vendor.socialMedia.isNotEmpty) ...{
                                                        ContactsCard(
                                                          email: vendor.name,
                                                          phone: vendor.phone,
                                                          website: vendor.website,
                                                          socialMedia: vendor.socialMedia,
                                                        ),
                                                      },
                                                      if (location.lastOpenAt.isNotEmpty) ...{
                                                        LastActivityStation(
                                                          lastOpenAt: location.lastOpenAt,
                                                          lastOpenInfoSource: location.lastOpenInfoSource,
                                                        ),
                                                      },
                                                      if (location.sharhId.isNotEmpty) ...{
                                                        IsMyCompanyComponent(
                                                          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                                                          companyId: location.sharhId,
                                                          isMyCompany: ValueNotifier(
                                                              StorageRepository.getBool(location.sharhId)),
                                                        ),
                                                      },
                                                      SizedBox(height: context.padding.bottom + 56),
                                                    } else if (state.getSingleStatus.isInProgress) ...{
                                                      const LocationSingleLoaderView()
                                                    }
                                                  ],
                                                ),
                                                ChargerReviewScreen(
                                                  scrollControllerChanged: scrollControllerChanged,
                                                  scrollController: controller,
                                                  chargerDetail: location,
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
                  BlocBuilder<ChargeLocationSingleBloc, ChargeLocationSingleState>(
                    builder: (context, state) {
                      return LocationSingleSheetBottomWidget(
                        onChargeTap: () {
                          isStationsSheet.value = 1;
                          context.read<PresentBottomSheetBloc>().add(ShowPresentBottomSheet(isPresented: true));
                          onToggled();
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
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
    bool isDragOpenFromLeft = animationController.isDismissed && details.globalPosition.dy < stationSingleSheetHeight;
    bool isDragCloseFromRight =
        animationController.isCompleted && details.globalPosition.dy > context.sizeOf.height - stationSingleSheetHeight;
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
