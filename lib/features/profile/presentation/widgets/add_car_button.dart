import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/add_car_bloc/add_car_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class AddCarBottomButton extends StatefulWidget {
  const AddCarBottomButton({super.key});

  @override
  State<AddCarBottomButton> createState() => _AddCarBottomButtonState();
}

class _AddCarBottomButtonState extends State<AddCarBottomButton> with TickerProviderStateMixin {
  late final AnimationController bottomButtonController;

  @override
  void initState() {
    super.initState();
    bottomButtonController = AnimationController(vsync: this, duration: AppConstants.animationDuration);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddCarBloc, AddCarState>(
      listener: (ctx, state) {
        if (state.currentStep == 0) {
          bottomButtonController.reverse();
        } else if (state.currentStep == 1) {
          bottomButtonController.forward();
        }
      },
      builder: (ctx, state) {
        return SizeTransition(
          sizeFactor: bottomButtonController,
          child: WButton(
            onTap: () {
              if (state.currentStep == 1) {
                WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                context.read<AddCarBloc>().add(SetModel());
              } else if (state.currentStep == 2) {
                if (state.temporaryConnectorTypes.length > 3) {
                  context.showPopUp(context, PopUpStatus.warning,
                      message: context.readLocalize(NavigatorLocaleKeys.connector_type_limit));
                } else {
                  context.read<AddCarBloc>().add(SetConnectorTypes());
                }
              } else if (state.currentStep == 3) {
                WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                context.read<AddCarBloc>().add(AddCar());
              }
            },
            margin: EdgeInsets.fromLTRB(16, 8, 16, context.padding.bottom + 8),
            text: context.localize(getButtonText(state.currentStep)),
            isDisabled: isDisabled(state),
            isLoading: state.status.isInProgress,
          ),
        );
      },
    );
  }

  String getButtonText(int currentStep) {
    if (currentStep == 2) {
      return NavigatorLocaleKeys.further;
    }
    return NavigatorLocaleKeys.confirm;
  }

  bool isDisabled(AddCarState state) {
    final car = state.car;
    final temporaryManufacturer = state.temporaryManufacturer;
    final otherManufacturer = state.otherMark;
    final temporaryModel = state.temporaryModel;
    final otherModel = state.otherModel;
    final temporaryConnectorTypes = state.temporaryConnectorTypes;
    final manufacturer = car.manufacturer;
    if (state.currentStep == 1) {
      if (temporaryManufacturer.id == 0) {
        return otherModel.isEmpty || otherManufacturer.isEmpty;
      }
      if (temporaryModel.id == 0) {
        return otherModel.isEmpty;
      }
      return temporaryModel.id == -1;
    }
    if (state.currentStep == 2) {
      return temporaryConnectorTypes.isEmpty;
    }
    if (state.currentStep == 3) {
      final number = car.stateNumber;
      final numberType = MyFunctions.carNumberType(number);
      return (car.stateNumber.isNotEmpty) && numberType == 0;
    }
    return false;
  }
}
