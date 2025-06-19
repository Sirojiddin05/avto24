import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/get_charge_locations_usecase.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unsave_stream_usecase.dart';
import 'package:avto_24_navigator_package/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/locations_list.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/search_filter_list.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late final LocationsBloc locationsBloc;

  @override
  void initState() {
    super.initState();
    locationsBloc = LocationsBloc(
      getChargeLocationsUseCase: GetChargeLocationsUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
      saveStreamUseCase: SaveUnSaveStreamUseCase(navigatorServiceLocator<LocationsRepositoryImpl>()),
    );
    final vendorScanned = StorageRepository.getInt(StorageKeys.vendorScanned);
    final locationScanned = StorageRepository.getInt(StorageKeys.locationScanned);
    if (vendorScanned != 0 && locationScanned != 0) {
      locationsBloc.add(SetSingleVendorEvent(vendor: vendorScanned));
    } else {
      locationsBloc.add(const GetLocationsEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: locationsBloc),
        BlocProvider.value(value: context.read<LanguageBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<FilterBloc, FilterState>(
            listenWhen: (o, n) {
              final isConnectorTypesChanged = o.connectorTypes != n.connectorTypes;
              final isPowerTypesChanged = o.powerTypes != n.powerTypes;
              final isStatusesChanged = o.statuses != n.statuses;
              final isPetrolTypesChanged = o.petrolTypes != n.petrolTypes;
              final isOtherFuelTypesChanged = o.otherFuelTypes != n.otherFuelTypes;
              return isConnectorTypesChanged || isPowerTypesChanged || isStatusesChanged || isPetrolTypesChanged || isOtherFuelTypesChanged;
            },
            listener: (ctx, state) {
              locationsBloc.add(
                FilterSetEvent(
                  connectorTypes: state.connectorTypes,
                  powerTypes: state.powerTypes,
                  locationStatuses: state.statuses,
                  petrolTypes: state.petrolTypes,
                  otherFuelTypes: state.otherFuelTypes,
                ),
              );
            },
          ),
          BlocListener<LanguageBloc, LanguageState>(
            listenWhen: (o, n) {
              final changed = o.changeLanguageStatus != n.changeLanguageStatus;
              final isNewSuccess = n.changeLanguageStatus.isSuccess;
              return changed && isNewSuccess;
            },
            listener: (ctx, state) => locationsBloc.add(const GetLocationsEvent()),
          ),
        ],
        child: Shimmer(
          child: const Scaffold(
            appBar: PreferredSize(
              preferredSize: Size(double.infinity, 84),
              child: SearchFilterList(),
            ),
            body: LocationsList(),
          ),
        ),
      ),
    );
  }
}
