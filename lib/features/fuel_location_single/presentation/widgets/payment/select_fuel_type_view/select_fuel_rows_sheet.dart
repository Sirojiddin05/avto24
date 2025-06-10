import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/selectable_row_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectFuelRowsSheet extends StatelessWidget {
  final Function({int? index, bool? next}) onChanged;

  const SelectFuelRowsSheet({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.colorScheme.primaryContainer,
        borderRadius: const BorderRadius.only(topRight: Radius.circular(10), topLeft: Radius.circular(10)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SheetHeadContainer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  context.localize(NavigatorLocaleKeys.select_column),
                  style: context.textTheme.displayMedium,
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      child: SvgPicture.asset(
                        AppConstants.icons.close,
                        package: AppConstants.packageImage,
                        color: AppColors.blueBayoux,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Divider(height: 1, color: context.theme.dividerColor, thickness: 1),
          BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
            builder: (context, state) {
              return ListView.separated(
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: state.columns.length,
                itemBuilder: (context, index) => SelectableRowItem(
                  isSelected: state.currentColumnIndex == index,
                  title: state.columns[index].name,
                  types: state.columns[index].fuels.map((e) => (e.fuel.name, e.fuel.available)).toList(),
                  onTap: () {
                    onChanged(index: index);
                    Navigator.pop(context);
                  },
                ),
                separatorBuilder: (context, index) => Divider(height: 1, indent: 48),
              );
            },
          ),
          SizedBox(height: context.padding.bottom + 16),
        ],
      ),
    );
  }
}
