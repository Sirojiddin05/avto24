import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AmountIndicator extends StatefulWidget {
  const AmountIndicator({super.key});

  @override
  State<AmountIndicator> createState() => _AmountIndicatorState();
}

class _AmountIndicatorState extends State<AmountIndicator> {
  final GlobalKey _key = LabeledGlobalKey("main_slider");
  double _position = 0;
  double _dragPosition = 0;
  double _dragPercentage = 0;

  void _onDrag(Offset globalPosition) {
    if (_key.currentContext == null) return;
    final renderBox = _key.currentContext!.findRenderObject() as RenderBox;

    final offset = renderBox.globalToLocal(globalPosition);
    final height = context.sizeOf.width * .65;

    double tempDragPosition = 0;
    if (offset.dy <= 0) {
      tempDragPosition = 0;
    } else if (offset.dy >= height) {
      tempDragPosition = height;
    } else {
      tempDragPosition = offset.dy;
    }

    setState(() {
      _position = tempDragPosition;
      _dragPosition = (height - tempDragPosition) <= 6 ? (height - 6) : tempDragPosition;
      _dragPercentage = _dragPosition / (height - 6);
    });
    final pos = ((context.read<FuelPaymentBloc>().state.columnType.barSize * (1 - _dragPercentage)) / 1).round() * 1;

    if (context.read<FuelPaymentBloc>().state.litre != pos) HapticFeedback.lightImpact();
    context.read<FuelPaymentBloc>().add(ChangeLitreEvent(pos));

    // if (pos.toString().endsWith('0') || pos.toString().endsWith('5'))
    // HapticFeedback.lightImpact();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((duration) {
      final percentage =
          context.read<FuelPaymentBloc>().state.litre / context.read<FuelPaymentBloc>().state.columnType.barSize;
      final height = context.sizeOf.width * .65;
      final h = (height - 6);
      final tempDragPosition = h - (h * percentage);
      setState(() {
        _position = tempDragPosition;
        _dragPosition = tempDragPosition.clamp(0, (height - 6));
        _dragPercentage = percentage.toDouble();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          height: context.sizeOf.width * .65,
          width: context.sizeOf.width,
        ),
        Positioned(
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onPanDown: (details) => _onDrag(details.globalPosition),
              onVerticalDragStart: (details) => _onDrag(details.globalPosition),
              onVerticalDragUpdate: (details) => _onDrag(details.globalPosition),
              child: AbsorbPointer(
                child: Container(
                  key: _key,
                  width: (context.sizeOf.width - 32) * .3,
                  height: context.sizeOf.width * .65,
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 70),
                    width: (context.sizeOf.width - 32) * .3,
                    height: (context.sizeOf.width * .65) - _dragPosition,
                    color: AppColors.limeGreen,
                  ),
                ),
              ),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: Duration(milliseconds: 70),
          right: (((context.sizeOf.width - 32) * .65)) + 4,
          top: _dragPosition - 20,
          child: GestureDetector(
            onPanDown: (details) => _onDrag(details.globalPosition),
            onVerticalDragStart: (details) => _onDrag(details.globalPosition),
            onVerticalDragUpdate: (details) => _onDrag(details.globalPosition),
            child: AbsorbPointer(
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.solitude,
                      border: Border.all(color: AppColors.solitude1, width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: BlocConsumer<FuelPaymentBloc, FuelPaymentState>(
                        listenWhen: (o, n) => o.litre != n.litre,
                        listener: (context, state) {
                          final percentage = state.litre / state.columnType.barSize;
                          final height = context.sizeOf.width * .65;
                          final h = (height - 6);
                          final tempDragPosition = h - (h * percentage);
                          setState(() {
                            _position = tempDragPosition;
                            _dragPosition = tempDragPosition.clamp(0, (height - 6));
                            _dragPercentage = percentage.toDouble();
                          });
                        },
                        builder: (context, state) {
                          return Column(
                            children: [
                              Text(
                                "${MyFunctions.formatDecimal(state.litre * state.columnType.fuel.price)} UZS",
                                style: context.textTheme.labelLarge?.copyWith(color: AppColors.cyprus, height: 1.2),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                "${MyFunctions.formatDecimal(state.litre)} ${context.localize(NavigatorLocaleKeys.litre).toLowerCase()}",
                                style: context.textTheme.labelMedium?.copyWith(color: AppColors.cyprus, height: 1.2),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 2),
                  AssetBundleWrapper(child: SvgPicture.asset(AppIcons.pointer)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
