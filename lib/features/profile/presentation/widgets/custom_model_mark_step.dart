import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/add_car_bloc/add_car_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class CustomModelMarkStep extends StatefulWidget {
  const CustomModelMarkStep({super.key});

  @override
  State<CustomModelMarkStep> createState() => _CustomModelMarkStepState();
}

class _CustomModelMarkStepState extends State<CustomModelMarkStep> {
  late final TextEditingController markController;
  late final TextEditingController modelController;

  @override
  void initState() {
    super.initState();
    final state = context.read<AddCarBloc>().state;
    markController = TextEditingController(text: state.otherMark);
    modelController = TextEditingController(text: state.otherModel);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: DefaultTextField(
            title: context.localize(NavigatorLocaleKeys.car_mark_name),
            hintText: context.localize(NavigatorLocaleKeys.input_mark),
            controller: markController,
            onChanged: (v) {
              context.read<AddCarBloc>().add(SetOtherMark(v));
            },
            onSubmitted: (String value) {},
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: DefaultTextField(
            title: context.localize(NavigatorLocaleKeys.car_model_name),
            hintText: context.localize(NavigatorLocaleKeys.input_model),
            controller: modelController,
            onChanged: (v) {
              context.read<AddCarBloc>().add(SetOtherModel(v));
            },
            onSubmitted: (String value) {},
          ),
        ),
      ],
    );
  }
}
