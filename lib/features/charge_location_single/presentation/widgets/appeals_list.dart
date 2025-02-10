import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/data/repository_imlp/appeal_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/usecases/get_appeals_usecase.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/usecases/send_appeal_usecase.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/blocs/appeal_bloc/appeal_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/appeal_make_item.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/default_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class AppealsList extends StatefulWidget {
  final String stationType;

  const AppealsList({
    super.key,
    required this.location,
    required this.stationType,
  });

  final int location;

  @override
  State<AppealsList> createState() => _AppealsListState();
}

class _AppealsListState extends State<AppealsList> {
  late TextEditingController appealController;
  late final ValueNotifier<int> appealNotifier;
  late final FocusNode focusNode;
  late final ScrollController controller;
  late final AppealBloc appealBloc;

  @override
  void initState() {
    super.initState();
    appealNotifier = ValueNotifier<int>(0);
    appealBloc = AppealBloc(
      stationType: widget.stationType,
      chargerAppealUseCase: SendAppealsUseCase(
        navigatorServiceLocator<ChargeLocationAppealRepositoryImpl>(),
      ),
      getAppealsUseCase: GetAppealsUseCase(
        navigatorServiceLocator<ChargeLocationAppealRepositoryImpl>(),
        // stationType: widget.stationType,
      ),
    )..add(GetAppealsEvent());
    appealController = TextEditingController();
    focusNode = FocusNode();
    controller = ScrollController();
  }

  @override
  void dispose() {
    appealController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider.value(value: appealBloc)],
      child: WKeyboardDismisser(
        child: BlocConsumer<AppealBloc, AppealState>(
          listener: (context, state) {
            if (state.sendAppealStatus.isFailure) {
              if (state.sendErrorMessage == NavigatorLocaleKeys.did_not_manage_to_do_your_request) {
                context.showPopUp(
                  context,
                  PopUpStatus.failure,
                  message: context.readLocalize(NavigatorLocaleKeys.did_not_manage_to_do_your_request),
                );
              } else {
                context.showPopUp(
                  context,
                  PopUpStatus.failure,
                  message: state.sendErrorMessage,
                );
              }
            } else if (state.sendAppealStatus.isSuccess) {
              Navigator.pop(context);
              context.showPopUp(
                context,
                PopUpStatus.success,
                message: context.readLocalize(NavigatorLocaleKeys.appeal_successfully_sent),
              );
            }
          },
          builder: (ctx, state) {
            return Container(
              margin: EdgeInsets.only(
                top: MediaQueryData.fromView(View.of(context)).padding.top,
              ),
              decoration: BoxDecoration(
                  color: context.colorScheme.background, borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.to_complain)),
                  if (state.getAppealsStatus.isInProgress) ...{
                    Padding(
                        padding: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom),
                        child: const Center(child: CircularProgressIndicator.adaptive()))
                  } else if (state.getAppealsStatus.isSuccess) ...{
                    if (state.appeals.isNotEmpty) ...{
                      Flexible(
                        child: Paginator(
                          shrinkWrap: true,
                          controller: controller,
                          physics: const BouncingScrollPhysics(),
                          separatorBuilder: (context, index) => index == state.appeals.length - 1
                              ? const SizedBox.shrink()
                              : Divider(color: context.theme.dividerColor, thickness: 1, height: 1, indent: 48),
                          paginatorStatus: state.getAppealsStatus,
                          itemBuilder: (BuildContext context, int index) {
                            final model = state.appeals[index];
                            return ValueListenableBuilder(
                              valueListenable: appealNotifier,
                              builder: (context, value, child) {
                                if (index == state.appeals.length - 1) {
                                  return Column(
                                    children: [
                                      AppealMakeItem(
                                        appealEntity: model,
                                        value: index,
                                        groupValue: value,
                                        onChanged: (int v) async {
                                          appealNotifier.value = v;
                                          await Future.delayed(AppConstants.animationDuration);
                                          FocusScope.of(context).requestFocus(focusNode);
                                        },
                                      ),
                                      AnimatedCrossFade(
                                        firstChild: Material(
                                          child: Container(
                                            color: context.colorScheme.background,
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                                            child: DefaultTextField(
                                              controller: appealController,
                                              hintText: context.localize(NavigatorLocaleKeys.input_appeal_reason),
                                              onChanged: (v) {
                                                setState(() {});
                                              },
                                              focusNode: focusNode,
                                              height: 84,
                                              maxLines: 3,
                                              inputFormatters: [
                                                LengthLimitingTextInputFormatter(500),
                                              ],
                                              hintStyle: Theme.of(context).textTheme.titleSmall,
                                              onSubmitted: (String value) {},
                                            ),
                                          ),
                                        ),
                                        secondChild: SizedBox(width: MediaQuery.sizeOf(context).width),
                                        crossFadeState: value == state.appeals.length - 1
                                            ? CrossFadeState.showFirst
                                            : CrossFadeState.showSecond,
                                        duration: AppConstants.animationDuration,
                                      ),
                                      const SizedBox(height: 8)
                                    ],
                                  );
                                }
                                return AppealMakeItem(
                                  appealEntity: model,
                                  value: index,
                                  groupValue: value,
                                  onChanged: (int v) async {
                                    appealNotifier.value = v;
                                  },
                                );
                              },
                            );
                          },
                          itemCount: state.appeals.length,
                          fetchMoreFunction: () {
                            ctx.read<AppealBloc>().add(GetMoreAppeals());
                          },
                          hasMoreToFetch: state.fetchMore,
                        ),
                      )
                    }
                  },
                  if (state.appeals.isNotEmpty) ...{
                    ValueListenableBuilder(
                      valueListenable: appealNotifier,
                      builder: (BuildContext context, value, Widget? child) {
                        return WButton(
                          isLoading: state.sendAppealStatus.isInProgress,
                          margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
                          isDisabled: appealController.text.isEmpty && appealNotifier.value == state.appeals.length - 1,
                          text: context.localize(NavigatorLocaleKeys.send),
                          onTap: () {
                            ctx.read<AppealBloc>().add(
                                  SendAppealEvent(
                                    location: widget.location,
                                    text: appealNotifier.value == state.appeals.length - 1
                                        ? appealController.text
                                        : state.appeals[appealNotifier.value].name,
                                    appealType: appealNotifier.value == state.appeals.length - 1
                                        ? 0
                                        : state.appeals[appealNotifier.value].id,
                                  ),
                                );
                          },
                        );
                      },
                    ),
                  },
                  SizedBox(height: MediaQuery.viewInsetsOf(context).bottom + 16)
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
