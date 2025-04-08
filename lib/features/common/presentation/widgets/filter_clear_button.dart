import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FilterClearButton extends StatelessWidget {
  const FilterClearButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      buildWhen: (previous, current) {
        return previous.isTemporaryFilterActive != current.isTemporaryFilterActive;
      },
      builder: (context, state) {
        return IgnorePointer(
          ignoring: !state.isTemporaryFilterActive,
          child: WScaleAnimation(
            onTap: () {
              context.read<FilterBloc>().add(const TemporaryStatesClearedEvent());
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 19),
              child: Text(
                context.localize(NavigatorLocaleKeys.clear),
                style: context.textTheme.headlineSmall!
                    .copyWith(color: !state.isTemporaryFilterActive ? AppColors.gullGrey : AppColors.dodgerBlue),
              ),
            ),
          ),
        );
      },
    );
  }
}
