import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_tapped_bloc/location_tapped_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/search_history_bloc/search_history_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/error_state_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/map_search_app_bar.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/search_empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/search_history_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/charge_location_item.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/list_fuel_card.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/widgets/home_tab_controller_provider.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class SearchPage extends StatefulWidget {
  final bool isForMap;

  const SearchPage({super.key, required this.isForMap});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late FocusNode focusNode;
  late LocationsBloc chargeLocationsBloc;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    focusNode = FocusNode()..requestFocus();
    chargeLocationsBloc = LocationsBloc(
      getChargeLocationsUseCase: GetChargeLocationsUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
    );
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: WKeyboardDismisser(
        child: BlocProvider<LocationsBloc>.value(
          value: chargeLocationsBloc,
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            body: Column(
              children: [
                SearchAppBar(focusNode: focusNode, controller: _searchController),
                BlocBuilder<LocationsBloc, LocationsState>(
                    buildWhen: (o, n) =>
                        o.searchPattern != n.searchPattern ||
                        o.locations != n.locations ||
                        o.getChargeLocationsStatus != n.getChargeLocationsStatus,
                    builder: (context, state) {
                      if (state.searchPattern.isEmpty) {
                        return SearchHistoryWidget(
                          onTap: (String value) {
                            _searchController.text = value;
                            context.read<LocationsBloc>().add(SetSearchPatternEvent(value));
                          },
                        );
                      } else {
                        if (state.getChargeLocationsStatus.isInProgress) {
                          return Expanded(
                            child: Center(
                              child: CircularProgressIndicator.adaptive(),
                            ),
                          );
                        }
                        if (state.getChargeLocationsStatus.isSuccess) {
                          if (state.locations.isEmpty) {
                            return Expanded(child: SearchEmptyStateWidget(isForMap: widget.isForMap));
                          }
                          return Expanded(
                            child: Paginator(
                              padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.viewInsetsOf(context).bottom + 16),
                              paginatorStatus: FormzSubmissionStatus.success,
                              itemBuilder: (ctx, index) {
                                final location = state.locations[index];
                                if (location.type == LocationType.FUEL.name) {
                                  return FuelLocationCard(
                                    key: ValueKey(location.commonStationId),
                                    location: location,
                                    highlightedTitle: state.searchPattern,
                                    onTap: () {
                                      context
                                          .read<SearchHistoryBloc>()
                                          .add(PostSearchHistoryEvent(location.commonStationId));
                                      HomeTabControllerProvider.of(context).controller.animateTo(0);
                                      Navigator.pop(context);
                                      context.read<LocationTappedBloc>().add(NewLocationTappedEvent(location));
                                    },
                                  );
                                }
                                return ChargeLocationCard(
                                  location: location,
                                  onTap: () {
                                    context
                                        .read<SearchHistoryBloc>()
                                        .add(PostSearchHistoryEvent(location.commonStationId));
                                    HomeTabControllerProvider.of(context).controller.animateTo(0);
                                    Navigator.pop(context);
                                    context.read<LocationTappedBloc>().add(NewLocationTappedEvent(location));
                                  },
                                );
                              },
                              separatorBuilder: (ctx, index) => const SizedBox(height: 12),
                              itemCount: state.locations.length,
                              fetchMoreFunction: () {
                                context.read<LocationsBloc>().add(const GetMoreLocationsEvent());
                              },
                              hasMoreToFetch: state.fetchMore,
                            ),
                          );
                        } else if (state.getChargeLocationsStatus.isFailure) {
                          return const ErrorStateTextWidget();
                        }
                        return const SizedBox.shrink();
                      }
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
