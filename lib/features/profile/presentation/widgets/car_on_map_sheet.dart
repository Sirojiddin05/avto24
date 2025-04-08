import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/car_on_map.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/car_on_map_bloc/car_on_map_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_radio_tile.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showCarOnMapSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (ctx) {
      return MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<CarOnMapBloc>()),
          BlocProvider.value(value: context.read<LanguageBloc>()),
        ],
        child: const CarOnMapSheet(),
      );
    },
  );
}

class CarOnMapSheet extends StatelessWidget {
  const CarOnMapSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: AnnotatedRegion(
        value: SystemUiOverlayStyle.light.copyWith(
          systemNavigationBarColor: context.themedColors.whiteToCyprus,
        ),
        child: SheetWrapper(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.car_on_map)),
              BlocBuilder<CarOnMapBloc, CarOnMapState>(
                builder: (context, state) {
                  return ListView.separated(
                    itemCount: CarOnMap.values.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final carOnMap = CarOnMap.values[index];
                      return WRadioTile(
                        title: carOnMap.title.tr(),
                        value: carOnMap,
                        groupValue: state.carOnMap,
                        icon: Image.asset(carOnMap.icon, width: 54, height: 28),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                        onChanged: (v) {
                          context.read<CarOnMapBloc>().add(CarOnMapChanged(v));
                          Navigator.pop(context);
                        },
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Divider(indent: 78, color: context.theme.dividerColor, height: 1, thickness: 1);
                    },
                  );
                },
              ),
              SizedBox(height: context.padding.bottom)
            ],
          ),
        ),
      ),
    );
  }
}
