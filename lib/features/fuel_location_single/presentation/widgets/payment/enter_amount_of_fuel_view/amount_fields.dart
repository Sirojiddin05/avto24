import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/range_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AmountFields extends StatefulWidget {
  const AmountFields({super.key});

  @override
  State<AmountFields> createState() => _AmountFieldsState();
}

class _AmountFieldsState extends State<AmountFields> {
  late final TextEditingController _priceAmountController;
  late final TextEditingController _litreAmountController;
  late final FuelPaymentBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = context.read<FuelPaymentBloc>();
    _priceAmountController =
        TextEditingController(text: MyFunctions.formatDecimal(bloc.state.columnType.fuel.price * bloc.state.litre));
    _litreAmountController = TextEditingController(text: "${bloc.state.litre}");
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FuelPaymentBloc, FuelPaymentState>(
      listenWhen: (o, n) => o.litre != n.litre,
      listener: (context, state) {
        final text = _priceAmountController.text;
        final priceValue = MyFunctions.formatDecimal(state.columnType.fuel.price * state.litre);
        final lengthDiff = (priceValue.length - text.length).abs();
        final keepCursor = lengthDiff <= 1;

        _priceAmountController.value = TextEditingValue(
          text: priceValue,
          selection: keepCursor ? _priceAmountController.selection : TextSelection.collapsed(offset: priceValue.length),
        );

        final litreText = _litreAmountController.text;
        final litreValue = MyFunctions.formatDecimal(state.litre);
        final litreLengthDiff = (litreValue.length - litreText.length).abs();
        final litreKeepCursor = litreLengthDiff <= 1;

        _litreAmountController.value = TextEditingValue(
          text: litreValue,
          selection:
              litreKeepCursor ? _litreAmountController.selection : TextSelection.collapsed(offset: litreValue.length),
        );

        // final text = _priceAmountController.text;
        // final priceValue = MyFunctions.formatDecimal(state.columnType.fuel.price * state.litre);
        // final differance = priceValue.length - text.length;
        // _priceAmountController.value = TextEditingValue(
        //   text: priceValue,
        //   selection: differance < 2 || -2 > differance
        //       ? _priceAmountController.selection
        //       : const TextSelection.collapsed(offset: -1),
        //   // composing: _priceAmountController.value.composing,
        // );
        // final text = _priceAmountController.text;
        // final priceValue = MyFunctions.formatDecimal(state.columnType.fuel.price * state.litre);
        // final lengthDiff = (priceValue.length - text.length).abs();
        // final keepCursor = lengthDiff <= 1;
        //
        // _priceAmountController.value = TextEditingValue(
        //   text: priceValue,
        //   selection: keepCursor ? _priceAmountController.selection : TextSelection.collapsed(offset: priceValue.length),
        // );
        // _priceAmountController.text = "${(state.columnType.fuel.price * state.litre).round()}";
        // _litreAmountController.text = MyFunctions.formatDecimal(state.litre);

        // final litreText = _litreAmountController.text;
        // final litreValue = MyFunctions.formatDecimal(state.litre);
        // final litreLengthDiff = (litreValue.length - litreText.length).abs();
        // final litreKeepCursor = litreLengthDiff <= 1;
        //
        // _litreAmountController.value = TextEditingValue(
        //   text: litreValue,
        //   selection:
        //       litreKeepCursor ? _litreAmountController.selection : TextSelection.collapsed(offset: litreValue.length),
        // );

        // final litreText = _litreAmountController.text;
        // final litreValue = MyFunctions.formatDecimal(state.litre);
        // final litreDifferance = litreValue.length - litreText.length;
        // _litreAmountController.value = TextEditingValue(
        //   text: litreValue,
        //   selection: litreDifferance < 2 || -2 > litreDifferance
        //       ? _litreAmountController.selection
        //       : const TextSelection.collapsed(offset: -1),
        // );
      },
      builder: (context, state) => Material(
        color: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 4),
                blurRadius: 6,
                spreadRadius: 0,
                color: AppColors.black.withValues(alpha: .05),
              ),
              BoxShadow(
                offset: Offset(0, 1),
                blurRadius: 0,
                spreadRadius: 1,
                color: AppColors.black.withValues(alpha: .05),
              ),
              BoxShadow(
                offset: Offset(0, 4),
                blurRadius: 6,
                spreadRadius: 1,
                color: AppColors.black.withValues(alpha: .05),
              ),
            ],
          ),
          child: Theme(
            data: context.theme.copyWith(
              inputDecorationTheme: context.theme.inputDecorationTheme.copyWith(
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                disabledBorder:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: DefaultTextField(
                    fill: true,
                    fillColor: AppColors.solitude,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      RangeNumberInputFormatter(min: 0, max: (500 * bloc.state.columnType.fuel.price).toDouble()),
                    ],
                    maxLines: 1,
                    controller: _priceAmountController,
                    onChanged: (value) {
                      num n = num.tryParse(value.replaceAll(" ", "")) ?? 0;
                      // final litreText = _litreAmountController.text;
                      // final litreValue = MyFunctions.formatDecimal(n / bloc.state.columnType.fuel.price);
                      // final litreLengthDiff = (litreValue.length - litreText.length).abs();
                      // final litreKeepCursor = litreLengthDiff <= 1;
                      //
                      // _litreAmountController.value = TextEditingValue(
                      //   text: litreValue,
                      //   selection: litreKeepCursor
                      //       ? _litreAmountController.selection
                      //       : TextSelection.collapsed(offset: litreValue.length),
                      // );
                      bloc.add(ChangeLitreEvent(n / bloc.state.columnType.fuel.price));
                    },
                    style: context.textTheme.headlineLarge,
                    suffix: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text("UZS", style: context.textTheme.labelMedium?.copyWith(color: AppColors.dodgerBlue)),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 9),
                  child: Text(
                    "=",
                    style: context.textTheme.headlineLarge
                        ?.copyWith(color: AppColors.heather, fontSize: 20, letterSpacing: 0, height: 1.3),
                  ),
                ),
                Expanded(
                  child: DefaultTextField(
                    fill: true,
                    fillColor: AppColors.solitude,
                    maxLines: 1,
                    controller: _litreAmountController,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(3),
                      RangeNumberInputFormatter(min: 0, max: 500),
                    ],
                    onChanged: (value) {
                      // _priceAmountController.text =
                      //     "${state.columnType.fuel.price * (num.tryParse(value.replaceAll(" ", "")) ?? 0)}";
                      // final text = _priceAmountController.text;
                      // final priceValue = MyFunctions.formatDecimal(
                      //     state.columnType.fuel.price * (num.tryParse(value.replaceAll(" ", "")) ?? 0));
                      // final lengthDiff = (priceValue.length - text.length).abs();
                      // final keepCursor = lengthDiff <= 1;
                      //
                      // _priceAmountController.value = TextEditingValue(
                      //   text: priceValue,
                      //   selection: keepCursor
                      //       ? _priceAmountController.selection
                      //       : TextSelection.collapsed(offset: priceValue.length),
                      // );
                      bloc.add(ChangeLitreEvent(num.tryParse(value.replaceAll(" ", "")) ?? 0));
                    },
                    style: context.textTheme.headlineLarge,
                    suffix: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text("Litr", style: context.textTheme.labelMedium?.copyWith(color: AppColors.dodgerBlue)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
