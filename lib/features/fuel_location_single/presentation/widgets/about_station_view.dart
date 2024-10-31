import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/contacts_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/facilities_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:i_watt_app/features/common/presentation/blocs/present_bottom_sheet/present_bottom_sheet_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/is_my_company_component.dart';
import 'package:i_watt_app/features/common/presentation/widgets/last_activity_station_widget.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/contacts_card.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/facilities_card.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/fuel_types_card.dart';

class AboutStationView extends StatefulWidget {
  final Function() onToggled;
  final Function(ScrollController, ScrollController) scrollControllerChanged;
  final ScrollController scrollController;
  final FuelBloc fuelBloc;

  const AboutStationView({
    super.key,
    required this.onToggled,
    required this.scrollControllerChanged,
    required this.scrollController,
    required this.fuelBloc,
  });

  @override
  State<AboutStationView> createState() => _AboutStationViewState();
}

class _AboutStationViewState extends State<AboutStationView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(() {
        widget.scrollControllerChanged(_scrollController, widget.scrollController);
      });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FuelBloc, FuelSingleState>(
      builder: (context, state) {
        final fuelDetail = state.fuelDetail;
        // final vendor = location.vendor;
        final facilities = fuelDetail.facilities;
        return ListView(
          controller: _scrollController,
          children: [
            FuelTypesCard(
              fuelDetail: fuelDetail,
              fuelBloc: widget.fuelBloc,
            ),
            if (state.fuelDetailStatus.isSuccess) ...{
              if (facilities.isNotEmpty) ...{
                FuelFacilitiesCard(
                  facilities: facilities,
                  onAll: () {
                    // isStationsSheet.value = 2;
                    context.read<PresentBottomSheetBloc>().add(ShowPresentBottomSheet(isPresented: true));
                    widget.onToggled();
                  },
                ),
              },
              if (fuelDetail.instagram.isNotEmpty ||
                  fuelDetail.phone.isNotEmpty ||
                  fuelDetail.website.isNotEmpty ||
                  fuelDetail.telegram.isNotEmpty ||
                  fuelDetail.youtube.isNotEmpty ||
                  fuelDetail.email.isNotEmpty) ...{
                FuelContactsCard(fuelDetail: fuelDetail),
              },
              if (fuelDetail.lastOpenAt.isNotEmpty) ...{
                LastActivityStation(
                  lastOpenAt: fuelDetail.lastOpenAt,
                  lastOpenInfoSource: fuelDetail.lastOpenInfoSource,
                ),
              },
              if (fuelDetail.sharhId.isNotEmpty) ...{
                IsMyCompanyComponent(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  companyId: fuelDetail.sharhId,
                  isMyCompany: ValueNotifier(StorageRepository.getBool(fuelDetail.sharhId)),
                ),
              },
              SizedBox(height: context.padding.bottom + 56),
            } else if (state.fuelDetailStatus.isInProgress) ...{
              const LocationSingleLoaderView()
            }
          ],
        );
      },
    );
  }
}
