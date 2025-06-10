import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:avto_24_navigator_package/core/util/enums/gasoline_types_enum.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_switch_tile.dart';

class FilterThirdPage extends StatelessWidget {
  final ScrollController controller;

  const FilterThirdPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller,
      padding: const EdgeInsets.only(top: 8),
      child: BlocBuilder<FilterBloc, FilterState>(
        buildWhen: (o, n) => o.temporaryPetrolTypes != n.temporaryPetrolTypes,
        builder: (context, state) {
          return Column(
            children: List.generate(PetrolTypes.values.length, (index) {
              final gasoline = PetrolTypes.values[index];
              final isSelected = state.temporaryPetrolTypes.contains(gasoline.key);
              return WSwitchTile(
                title: gasoline.title,
                isSelectedDefault: isSelected,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                includeIcon: true,
                hasDivider: PetrolTypes.values.length - 1 != index,
                icon: AnimatedCrossFade(
                  crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                  firstChild: SvgPicture.asset(
                    package: AppConstants.packageImage,
                    AppConstants.icons.selectedGasoline,
                    width: 40,
                    height: 40,
                  ),
                  secondChild: SvgPicture.asset(
                    package: AppConstants.packageImage,
                    AppConstants.icons.unselectedGasoline,
                    width: 40,
                    height: 40,
                  ),
                  duration: const Duration(milliseconds: 300),
                ),
                onSwitch: (val) {
                  context.read<FilterBloc>().add(SelectTemporaryPetrolTypeEvent(gasolineKey: gasoline.key));
                },
              );
            }),
          );
        },
      ),
    );
  }
}
