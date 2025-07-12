import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_loader_view.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/is_my_company_component.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/last_activity_station_widget.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/community_commitment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class LocationStatusView extends StatelessWidget {
  const LocationStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FuelBloc, FuelSingleState>(
      builder: (context, state) {
        final fuelDetail = state.fuelDetail;
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if(state.fuelDetailStatus.isSuccess)...{
              CommunityCommitment(
                openVotes: fuelDetail.openStatusVotes,
                closeVotes: fuelDetail.closedStatusVotes,
                allowedToVoteTime: fuelDetail.nextOpenStatusVoteAt,
                totalVotesCount: fuelDetail.totalOpenStatusVotesCount,
                id: fuelDetail.id,
                isOpenCloseLoading: state.sendOpenClosedStatus,
              ),
              if (fuelDetail.lastOpenAt.isNotEmpty) ...{
                LastActivityStation(
                  lastOpenAt: fuelDetail.lastOpenAt,
                  lastOpenInfoSource: fuelDetail.lastOpenInfoSource,
                  warningAboutZapravkaInfo: fuelDetail.warningAboutZapravkaInfo,
                ),
              },
              if (fuelDetail.sharhId.isNotEmpty) ...{
                IsMyCompanyComponent(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  companyId: fuelDetail.sharhId,
                  isMyCompany: ValueNotifier(StorageRepository.getBool(fuelDetail.sharhId)),
                ),
              },
              SizedBox(height: context.padding.bottom + 56),
            }else if(state.fuelDetailStatus.isInProgress)...{
              const LocationSingleLoaderView()
            }
          ],
        );
      },
    );
  }
}
