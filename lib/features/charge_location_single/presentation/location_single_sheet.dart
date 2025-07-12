import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/repository_imlp/charge_location_single_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/usecases/get_charge_location_single_usecase.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/charger_review_screen.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/background_image.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/charging_points_card.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/charging_stations_sheet.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/contacts_card.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/draggable_head.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/facilities_card.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/facilities_sheet.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/header_address.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/header_tab_bar.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/header_top.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_body_wrapper.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_sheet_bottom_widget.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/min_balance_card.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/charging_process_bloc/charging_process_bloc.dart';
import 'package:avto_24_navigator_package/features/common/data/repositories_impl/socket_repository_impl.dart';
import 'package:avto_24_navigator_package/features/common/domain/usecases/connector_status_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/is_my_company_component.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/last_activity_station_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

Future<void> showChargeLocationSingle(
  BuildContext context, {
  required int id,
  required String title,
  required String address,
  required double latitude,
  required double longitude,
}) async {
  final _sheet = MultiBlocProvider(
    providers: [
      BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
      BlocProvider.value(value: context.read<ChargingProcessBloc>()),
      BlocProvider.value(value: context.read<AuthenticationBloc>()),
      BlocProvider.value(value: context.read<AboutUsBloc>()),
      BlocProvider.value(value: context.read<LanguageBloc>()),
    ],
    child: ChargeLocationSingleSheet(
      id: id,
      title: title,
      address: address,
      midSize: false,
      latitude: latitude,
      longitude: longitude,
    ),
  );
  await showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    builder: (ctx) {
      return _sheet;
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
  late final ValueNotifier<int> tabIndex;
  late final DraggableScrollableController draggableScrollableController;
  late final ValueNotifier<double> headerOpacity;
  late final ValueNotifier<double> dragStickTop;
  late final ChargeLocationSingleBloc chargeLocationSingleBloc;
  late final CarouselSliderController carouselController;
  late final ReviewBloc reviewBloc;
  bool isOpened = false;

  @override
  void initState() {
    super.initState();
    tabIndex = ValueNotifier<int>(0);
    carouselController = CarouselSliderController();
    headerOpacity = ValueNotifier(widget.midSize ? 1 : 0);
    dragStickTop = ValueNotifier(widget.midSize ? 20 : 0);
    draggableScrollableController = DraggableScrollableController()..addListener(draggableListener);
    chargeLocationSingleBloc = ChargeLocationSingleBloc(
      getChargeLocationSingleUseCase: GetChargeLocationSingleUseCase(
        navigatorServiceLocator<ChargeLocationSingleRepositoryImpl>(),
      ),
      connectorStatusStreamUseCase: ConnectorStatusStreamUseCase(
        navigatorServiceLocator<SocketRepositoryImpl>(),
      ),
      saveStreamUseCase: SaveUnSaveStreamUseCase(
        navigatorServiceLocator<LocationsRepositoryImpl>(),
      ),
      latitude: widget.latitude,
      longitude: widget.longitude,
    )..add(GetLocationSingle(widget.id));
    reviewBloc = ReviewBloc();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: context.themedColors.whiteToCyprus,
      ),
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: chargeLocationSingleBloc),
          BlocProvider.value(value: reviewBloc),
          BlocProvider.value(value: context.read<LanguageBloc>()),
        ],
        child: BlocListener<ChargeLocationSingleBloc, ChargeLocationSingleState>(
          listenWhen: (o, n) => o.selectedStationIndex != n.selectedStationIndex,
          listener: (context, state) {
            carouselController.animateToPage(state.selectedStationIndex);
          },
          child: Shimmer(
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
                      snapSizes: const [.7, .83, 1],
                      minChildSize: .68,
                      initialChildSize: widget.midSize ? .83 : .7,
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
                                      }
                                      if (state.getSingleStatus.isSuccess && state.location.sharhId.isNotEmpty) {
                                        reviewBloc.add(GetReviewListEvent(companyId: state.location.sharhId));
                                      }
                                    },
                                    buildWhen: (o, n) => o.getSingleStatus != n.getSingleStatus,
                                    builder: (ctx, state) {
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
                                                    : context.read<LanguageBloc>().getHasDynamicValueText(
                                                        MyFunctions.getDistanceValue(),
                                                        ["${location.distance}"],
                                                      )
                                                // : MyFunctions.getDistanceValue(),
                                                ),
                                          ),
                                          SliverPersistentHeader(
                                            pinned: true,
                                            delegate: ChargerLocationSingleHeaderTabBar(
                                              chargerDetail: state.location,
                                              tabIndex: tabIndex,
                                              onTab: (index) {
                                                tabIndex.value = index;
                                              },
                                            ),
                                          ),
                                          ValueListenableBuilder(
                                            valueListenable: tabIndex,
                                            builder: (context, value, child) {
                                              if (value == 0) {
                                                return SliverToBoxAdapter(
                                                  child: Column(
                                                    children: [
                                                      if (state.getSingleStatus.isSuccess) ...{
                                                        if (vendor.minimumBalance.isNotEmpty) ...{
                                                          MinBalanceCard(minBalance: vendor.minimumBalance),
                                                        },
                                                        ConnectorsCard(
                                                          chargers: chargers,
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
                                                          onTap: () {
                                                            showMaterialModalBottomSheet(
                                                              context: context,
                                                              isDismissible: true,
                                                              enableDrag: true,
                                                              backgroundColor: Colors.transparent,
                                                              builder: (ctx) {
                                                                return MultiBlocProvider(
                                                                  providers: [
                                                                    BlocProvider.value(value: chargeLocationSingleBloc),
                                                                    BlocProvider.value(
                                                                        value: context.read<AuthenticationBloc>()),
                                                                    BlocProvider.value(
                                                                        value: context.read<ChargingProcessBloc>()),
                                                                    BlocProvider.value(
                                                                        value: context.read<LanguageBloc>()),
                                                                    BlocProvider.value(
                                                                        value:
                                                                            context.read<ChargeLocationSingleBloc>()),
                                                                  ],
                                                                  child: StationSingleSheet(
                                                                    carouselController: carouselController,
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          },
                                                        ),
                                                        if (facilities.isNotEmpty) ...{
                                                          FacilitiesCard(
                                                            facilities: facilities,
                                                            onAll: () {
                                                              showMaterialModalBottomSheet(
                                                                context: context,
                                                                isDismissible: true,
                                                                enableDrag: true,
                                                                backgroundColor: Colors.transparent,
                                                                builder: (ctx) {
                                                                  return MultiBlocProvider(
                                                                    providers: [
                                                                      BlocProvider.value(
                                                                          value: chargeLocationSingleBloc),
                                                                      BlocProvider.value(
                                                                          value: context.read<LanguageBloc>()),
                                                                    ],
                                                                    child: FacilitiesSheet(),
                                                                  );
                                                                  // return BlocProvider.value(
                                                                  //   value: chargeLocationSingleBloc,
                                                                  //   child: const FacilitiesSheet(),
                                                                  // );
                                                                },
                                                              );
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
                                                            warningAboutZapravkaInfo: false,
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
                                                );
                                              } else {
                                                return ChargerReviewScreen(chargerDetail: location);
                                              }
                                            },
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
                    builder: (ctx, state) {
                      return BlocProvider.value(
                        value: context.read<LanguageBloc>(),
                        child: LocationSingleSheetBottomWidget(
                          onChargeTap: () {
                            showMaterialModalBottomSheet(
                              context: context,
                              isDismissible: true,
                              enableDrag: true,
                              backgroundColor: Colors.transparent,
                              builder: (ctx) {
                                return MultiBlocProvider(
                                  providers: [
                                    BlocProvider<ChargeLocationSingleBloc>.value(value: chargeLocationSingleBloc),
                                    BlocProvider.value(value: context.read<AuthenticationBloc>()),
                                    BlocProvider.value(value: context.read<ChargingProcessBloc>()),
                                    BlocProvider.value(value: context.read<LanguageBloc>()),
                                    BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
                                  ],
                                  child: StationSingleSheet(
                                    carouselController: carouselController,
                                  ),
                                );
                              },
                            );
                          },
                        ),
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
