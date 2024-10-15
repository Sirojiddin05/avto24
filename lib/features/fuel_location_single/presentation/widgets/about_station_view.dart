import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/contacts_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/facilities_card.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:i_watt_app/features/common/presentation/blocs/present_bottom_sheet/present_bottom_sheet_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/fuel_types_card.dart';

class AboutStationView extends StatefulWidget {
  final Function() onToggled;
  final Function(ScrollController, ScrollController) scrollControllerChanged;
  final ScrollController scrollController;
  const AboutStationView({
    super.key,
    required this.onToggled,
    required this.scrollControllerChanged,
    required this.scrollController,
  });

  @override
  State<AboutStationView> createState() => _AboutStationViewState();
}

class _AboutStationViewState extends State<AboutStationView> with ChangeNotifier {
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
    return BlocBuilder<ChargeLocationSingleBloc, ChargeLocationSingleState>(builder: (context, state) {
      final location = state.location;
      final vendor = location.vendor;
      final chargers = location.chargers;
      final facilities = location.facilities;
      return ListView(
        controller: _scrollController,
        children: [
          const FuelTypesCard(),
          if (state.getSingleStatus.isSuccess) ...{
            if (facilities.isNotEmpty) ...{
              FacilitiesCard(
                facilities: facilities,
                onAll: () {
                  // isStationsSheet.value = 2;
                  context.read<PresentBottomSheetBloc>().add(ShowPresentBottomSheet(isPresented: true));
                  widget.onToggled();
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
            SizedBox(height: context.padding.bottom + 56),
          } else if (state.getSingleStatus.isInProgress) ...{
            const LocationSingleLoaderView()
          }
        ],
      );
    });
  }
}
