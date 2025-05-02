import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/selectable_row_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectFuelRowsSheet extends StatelessWidget {
  const SelectFuelRowsSheet({super.key});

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
                  "Kolonkani tanlang",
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
                      child: SvgPicture.asset(AppIcons.close, color: AppColors.blueBayoux),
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
                itemCount: 5,
                itemBuilder: (context, index) => SelectableRowItem(
                  isSelected: state.currentColumn == index + 1,
                  title: "№${index + 1}",
                  types: [("AI-80", false), ("AI-92", false), ("AI-95", true), ("AI-100", false)],
                  onTap: () {
                    context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(index + 1));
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
