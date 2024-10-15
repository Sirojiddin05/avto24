import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:i_watt_app/features/authorization/presentation/pages/sign_in.dart';
import 'package:i_watt_app/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';

import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/review_screen.dart';
import 'package:vibration/vibration.dart';

class FuelSavedUnSaveButton extends StatefulWidget {
  final double size;
  final FuelBloc fuelBloc;
  final MapStationDetailEntity fuelDetail;

  const FuelSavedUnSaveButton(
      {super.key,
      this.size = 20,
      required this.fuelBloc,
      required this.fuelDetail});

  @override
  State<FuelSavedUnSaveButton> createState() => _FuelSavedUnSaveButtonState();
}

class _FuelSavedUnSaveButtonState extends State<FuelSavedUnSaveButton> {
  bool isSaved = false;
  @override
  void initState() {
    isSaved = widget.fuelDetail.isFavorite;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () async {
        if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
          Vibration.vibrate(amplitude: 32, duration: 40);
        } else if (Platform.isIOS) {
          HapticFeedback.lightImpact();
        }
        if (context
            .read<AuthenticationBloc>()
            .state
            .authenticationStatus
            .isUnAuthenticated) {
          showLoginDialog(
            context,
            onConfirm: () {
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const SignInPage()));
            },
          );
        } else {
          setState(() {
            isSaved = !isSaved;
            widget.fuelBloc.add(SendSaveEvent(
                isSaved: isSaved,
                id: widget.fuelBloc.state.fuelDetail.commonStationId));
          });
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SvgPicture.asset(
          isSaved ? AppIcons.saved : AppIcons.unSaved,
          height: widget.size,
          width: widget.size,
        ),
      ),
    );
  }
}
