import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/instructions_type.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/about_us_bloc/about_us_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/connector_types_bloc/connector_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/facilities_bloc/facilities_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/internet_bloc/internet_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_statuses_bloc/location_statuses_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/navigation/presentation/blocs/instructions_bloc/instructions_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatelessWidget {
  static Route route() => MaterialPageRoute<void>(
        builder: (_) => const SplashScreen(),
      );

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetBloc, InternetState>(
      listenWhen: (state1, state2) => state1.isConnected != state2.isConnected,
      listener: (context, state) {
        final isConnected = state.isConnected;
        if (isConnected ?? false) {
          context.read<FacilitiesBloc>().add(GetFacilitiesEvent());
          context.read<InstructionsBloc>().add(GetInstructionsEvent(InstructionsType.instruction.name));
          context.read<ConnectorTypesBloc>().add(GetConnectorTypesEvent());
          context.read<PowerTypesBloc>().add(GetPowerTypesEvent());
          context.read<LocationStatusesBloc>().add(GetLocationStatusesEvent());
          context.read<AboutUsBloc>().add(GetHelpEvent());
        }
      },
      child: BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
        builder: (context, themeState) {
          return AnnotatedRegion(
            value: SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: Colors.transparent,
              statusBarBrightness: themeState.appTheme.isDark ? Brightness.dark : null,
              statusBarIconBrightness: themeState.appTheme.isDark ? Brightness.light : null,
              systemNavigationBarColor: context.theme.scaffoldBackgroundColor,
            ),
            child: Scaffold(
              body: Center(
                child: AssetBundleWrapper(
                  child: SvgPicture.asset(
                    AppIcons.splashLogo,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
