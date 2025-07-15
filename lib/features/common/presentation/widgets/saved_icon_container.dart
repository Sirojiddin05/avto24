import 'dart:io';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/save_unsave_bloc/save_un_save_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/list/data/repository_impl/charge_locations_repository_impl.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/domain/usecases/save_unave_location_usecase.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:vibration/vibration.dart';

class SavedUnSaveButton extends StatelessWidget {
  final double size;
  final LocationEntity location;
  final bool isDisabled;

  const SavedUnSaveButton({
    super.key,
    required this.location,
    this.size = 20,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SaveUnSaveBloc>(
      key: ValueKey(location.id.toString() + location.isFavorite.toString()),
      create: (context) => SaveUnSaveBloc(
        location: location,
        saveChargeLocationUseCase: SaveUnSaveChargeLocationUseCase(
          navigatorServiceLocator<LocationsRepositoryImpl>(),
        ),
      ),
      child: BlocConsumer<SaveUnSaveBloc, SaveUnSaveState>(
        listenWhen: (o, n) => o.status != n.status,
        listener: (context, state) {
          if (state.status.isFailure) {
            context.showPopUp(context, PopUpStatus.failure, message: state.error);
          } else if (state.status.isSuccess) {
            context.showPopUp(context, PopUpStatus.success, message: "state.message");
          }
        },
        builder: (context, state) {
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              if (isDisabled) return;
              if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                Vibration.vibrate(amplitude: 32, duration: 40);
              } else if (Platform.isIOS) {
                HapticFeedback.lightImpact();
              }
              if (context.read<AuthenticationBloc>().state.authenticationStatus.isUnAuthenticated) {
                showLoginSheet(
                  context,
                  onConfirm: () {
                    context.read<AuthenticationBloc>().add(CallLoginEvent());
                    // Navigator.of(context).push(MaterialWithModalsPageRoute(builder: (context) => const SignInPage()));
                  },
                );
              } else {
                context.read<SaveUnSaveBloc>().add(const SaveEvent());
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SvgPicture.asset(
                state.location.isFavorite ? PackageIcons.saved : PackageIcons.unSaved,
                package: AppConstants.packageImage,
                height: size,
                width: size,
              ),
            ),
          );
        },
      ),
    );
  }
}
