import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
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
        print("priceValue before: $text");
        final priceValue = MyFunctions.formatDecimal(state.columnType.fuel.price * state.litre);
        print("priceValue after: $priceValue");
        final lengthDiff = (priceValue.length - text.length).abs();
        final keepCursor = lengthDiff <= 1;

        _priceAmountController.value = TextEditingValue(
          text: priceValue == '0' ? '' : priceValue,
          selection: keepCursor ? _priceAmountController.selection : TextSelection.collapsed(offset: priceValue.length),
        );

        final litreText = _litreAmountController.text;
        print("litreValue before: $litreText");

        final litreValue = MyFunctions.formatDecimal(state.litre);
        print("litreValue after: $litreValue");

        final litreLengthDiff = (litreValue.length - litreText.length).abs();
        final litreKeepCursor = litreLengthDiff <= 1;

        _litreAmountController.value = TextEditingValue(
          text: state.litre == 0 ? '' : litreValue,
          selection:
              litreKeepCursor ? _litreAmountController.selection : TextSelection.collapsed(offset: litreValue.length),
        );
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
                    hintText: '0',
                    fill: true,
                    fillColor: AppColors.solitude,
                    onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      RangeNumberInputFormatter(min: 0, max: (500 * bloc.state.columnType.fuel.price).toDouble()),
                    ],
                    maxLines: 1,
                    controller: _priceAmountController,
                    onChanged: (value) {
                      num n = num.tryParse(value.replaceAll(" ", "")) ?? 0;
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
                    hintText: '0',
                    fill: true,
                    fillColor: AppColors.solitude,
                    maxLines: 1,
                    controller: _litreAmountController,
                    onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(3),
                      RangeNumberInputFormatter(min: 0, max: 500),
                    ],
                    onChanged: (value) {
                      bloc.add(ChangeLitreEvent(num.tryParse(value.replaceAll(" ", "")) ?? 0));
                    },
                    style: context.textTheme.headlineLarge,
                    suffix: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text(
                        context.localize(NavigatorLocaleKeys.litre),
                        style: context.textTheme.labelMedium?.copyWith(color: AppColors.dodgerBlue),
                      ),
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
