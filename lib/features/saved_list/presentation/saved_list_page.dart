import 'dart:io';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/error_state_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/charge_location_cards_loader.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/charge_location_item.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/list_fuel_card.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/home_tab_controller_provider.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:vibration/vibration.dart';

class SavedListScreen extends StatefulWidget {
  const SavedListScreen({super.key});

  @override
  State<SavedListScreen> createState() => _SavedListScreenState();
}

class _SavedListScreenState extends State<SavedListScreen> {
  late final LocationsBloc locationsBloc;

  @override
  void initState() {
    super.initState();
    locationsBloc = LocationsBloc(
      getChargeLocationsUseCase: GetChargeLocationsUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
    )..add(const SetFavouriteEvent(isFavourite: true));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: locationsBloc),
        BlocProvider.value(value: context.read<LanguageBloc>()),
      ],
      child: Shimmer(
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.only(top: context.padding.top),
            child: BlocBuilder<LocationsBloc, LocationsState>(
              buildWhen: (o, n) => o.getChargeLocationsStatus != n.getChargeLocationsStatus || o.locations != n.locations,
              builder: (context, state) {
                if (state.getChargeLocationsStatus.isInProgress) {
                  return const ChargeLocationCardsLoader();
                } else if (state.getChargeLocationsStatus.isSuccess) {
                  if (state.locations.isEmpty) {
                    return RefreshIndicator.adaptive(
                      backgroundColor: context.colorScheme.primaryContainer,
                      onRefresh: () async {
                        if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                          Vibration.vibrate(amplitude: 32, duration: 40);
                        } else if (Platform.isIOS) {
                          HapticFeedback.lightImpact();
                        }
                        context.read<LocationsBloc>().add(const GetLocationsEvent());
                      },
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: context.sizeOf.height - kToolbarHeight - context.padding.bottom,
                          child: Center(
                            child: EmptyStateWidget(
                              title: context.localize(NavigatorLocaleKeys.there_are_no_saved_stations),
                              subtitle: context.localize(NavigatorLocaleKeys.you_have_not_save_stations_yet),
                              icon: AppImages.emptyStation,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                  final itemNumber = state.locations.length;
                  return RefreshIndicator.adaptive(
                    backgroundColor: context.colorScheme.primaryContainer,
                    onRefresh: () async {
                      if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                        Vibration.vibrate(amplitude: 32, duration: 40);
                      } else if (Platform.isIOS) {
                        HapticFeedback.lightImpact();
                      }
                      context.read<LocationsBloc>().add(const GetLocationsEvent());
                    },
                    child: Paginator(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom),
                      paginatorStatus: FormzSubmissionStatus.success,
                      itemCount: itemNumber,
                      fetchMoreFunction: () {
                        context.read<LocationsBloc>().add(const GetMoreLocationsEvent());
                      },
                      hasMoreToFetch: state.fetchMore,
                      itemBuilder: (ctx, index) {
                        final location = state.locations[index];
                        if (location.type == LocationType.FUEL.name) {
                          return FuelLocationCard(
                            location: location,
                            highlightedTitle: state.searchPattern,
                            hasSavedIcon: true,
                            onTap: () {
                              HomeTabControllerProvider.of(context).controller.animateTo(0);
                              context.read<LocationTappedBloc>().add(NewLocationTappedEvent(location));
                            },
                          );
                        }
                        return ChargeLocationCard(
                          location: location,
                          highlightedTitle: state.searchPattern,
                          hasSavedIcon: true,
                          onTap: () async {
                            HomeTabControllerProvider.of(context).controller.animateTo(0);
                            context.read<LocationTappedBloc>().add(NewLocationTappedEvent(location));
                          },
                        );
                      },
                      separatorBuilder: (ctx, index) => const SizedBox(height: 16),
                    ),
                  );
                } else if (state.getChargeLocationsStatus.isFailure) {
                  return const ErrorStateTextWidget();
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}
