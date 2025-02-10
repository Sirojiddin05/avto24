import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/is_my_company_component.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/last_activity_station_widget.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/community_commitment_widget.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/contacts_card.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/facilities_card.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/facilities_sheet.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/fuel_types_card.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class AboutStationView extends StatefulWidget {
  final Function(ScrollController, ScrollController) scrollControllerChanged;
  final ScrollController? scrollController;
  final FuelBloc fuelBloc;

  const AboutStationView({
    super.key,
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
    _scrollController = widget.scrollController ?? ScrollController();
    // ..addListener(() {
    //   widget.scrollControllerChanged(_scrollController, widget.scrollController);
    // });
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
        return Column(
          // controller: _scrollController,
          children: [
            CommunityCommitment(
              openVotes: fuelDetail.openStatusVotes,
              closeVotes: fuelDetail.closedStatusVotes,
              allowedToVoteTime: fuelDetail.nextOpenStatusVoteAt,
              totalVotesCount: fuelDetail.totalOpenStatusVotesCount,
              id: fuelDetail.id,
              isOpenCloseLoading: state.sendOpenClosedStatus,
            ),
            FuelTypesCard(
              fuelDetail: fuelDetail,
              fuelBloc: widget.fuelBloc,
              stationId: state.fuelDetail.id,
              changedFuels: state.changedFuels,
              isAllowedToVote: MyFunctions.isAllowedToVoteFunc(
                state.fuelDetail.nextOpenStatusVoteAt,
              ),
            ),
            if (state.fuelDetailStatus.isSuccess) ...{
              if (facilities.isNotEmpty) ...{
                FuelFacilitiesCard(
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
                            BlocProvider.value(value: context.read<FuelBloc>()),
                            BlocProvider.value(value: context.read<LanguageBloc>()),
                          ],
                          child: const FuelFacilitiesSheet(),
                        );
                      },
                    );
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
                  warningAboutZapravkaInfo: fuelDetail.warningAboutZapravkaInfo,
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
