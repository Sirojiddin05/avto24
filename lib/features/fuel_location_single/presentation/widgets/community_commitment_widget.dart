import 'dart:async';

import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/white_wrapper_container.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class CommunityCommitment extends StatefulWidget {
  final double openVotes;
  final double closeVotes;
  final int totalVotesCount;
  final String allowedToVoteTime;
  final int id;
  final FormzSubmissionStatus isOpenCloseLoading;

  const CommunityCommitment({
    super.key,
    required this.openVotes,
    required this.closeVotes,
    required this.allowedToVoteTime,
    required this.totalVotesCount,
    required this.id,
    required this.isOpenCloseLoading,
  });

  @override
  State<CommunityCommitment> createState() => _CommunityCommitmentState();
}

class _CommunityCommitmentState extends State<CommunityCommitment> {
  bool isAllowedToVote = false;
  Timer timer = Timer(Duration.zero, () {});
  int leftSeconds = 0;
  int tappedButton = -1;

  @override
  void initState() {
    super.initState();
    setIsAllowedToVote();
  }

  void setIsAllowedToVote() {
    isAllowedToVote = MyFunctions.isAllowedToVoteFunc(widget.allowedToVoteTime);
    if (!isAllowedToVote) {
      leftSeconds = leftSecondsFunc();
      if (!timer.isActive) {
        timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          leftSeconds--;
          isAllowedToVote = MyFunctions.isAllowedToVoteFunc(widget.allowedToVoteTime);
          setState(() {});
          if (leftSeconds == 0) {
            timer.cancel();
          }
        });
      }
    }
  }

  @override
  void didUpdateWidget(covariant CommunityCommitment oldWidget) {
    setIsAllowedToVote();
    super.didUpdateWidget(oldWidget);
  }

  int leftSecondsFunc() {
    final allowedToVoteTime = DateTime.tryParse(widget.allowedToVoteTime);
    if (allowedToVoteTime == null) {
      return 0;
    }
    final now = DateTime.now();
    return allowedToVoteTime.difference(now).inSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final sliderWidth = context.sizeOf.width - 120;
    final totalVotes = widget.openVotes + widget.closeVotes;
    final openVotesPercent = totalVotes == 0 ? 0 : (widget.openVotes / totalVotes) * 100;
    final closeVotesPercent = totalVotes == 0 ? 0 : (widget.closeVotes / totalVotes) * 100;
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listenWhen: (o, n) => o.authenticationStatus != n.authenticationStatus,
      listener: (context, state) {
        context.read<FuelBloc>().add(GetFuelDetailsWithoutLoadingEvent(id: widget.id));
      },
      child: WhiteWrapperContainer(
        margin: const EdgeInsets.all(16).copyWith(bottom: 8),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: AnimatedSize(
          duration: AppConstants.animationDuration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    flex: 2,
                    child: Text(
                      context.localize(NavigatorLocaleKeys.community_commitment),
                      maxLines: 1,
                      style: context.textTheme.headlineLarge?.copyWith(color: AppColors.tangaroa),
                    ),
                  ),
                  if (totalVotes > 0) ...{
                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.only(left: 4),
                        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                        decoration: BoxDecoration(
                          color: AppColors.solitude2,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${widget.totalVotesCount} ${context.localize(MyFunctions.getVotesDueToQuantity(widget.totalVotesCount))}',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: AppColors.eastBay,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                  }
                ],
              ),
              const SizedBox(height: 4),
              Text(
                isAllowedToVote
                    ? context.watchLocalize(NavigatorLocaleKeys.participate_in_voting)
                    : context.watchLocalize(
                        NavigatorLocaleKeys.you_can_vote_after,
                        [remainingTime(context)],
                      ),
                style: context.textTheme.labelMedium?.copyWith(
                  color: AppColors.eastBay,
                ),
                textAlign: TextAlign.center,
              ),
              if (totalVotes > 0) ...{
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${closeVotesPercent.toStringAsFixed(0)}%",
                      style: context.textTheme.labelLarge?.copyWith(
                        color: AppColors.amaranth,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Stack(
                      children: [
                        Container(
                          height: 12,
                          width: sliderWidth,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              Container(
                                height: 12,
                                color: AppColors.amaranth,
                                width: (sliderWidth * closeVotesPercent) / 100,
                              ),
                              Container(
                                height: 12,
                                color: AppColors.limeGreen,
                                width: (sliderWidth * openVotesPercent) / 100,
                              ),
                            ],
                          ),
                        ),
                        if (openVotesPercent > 0 && closeVotesPercent > 0) ...{
                          Positioned(
                            left: (sliderWidth * closeVotesPercent / 100) - 1,
                            child: Container(
                              color: AppColors.white,
                              width: 2,
                              height: 12,
                            ),
                          )
                        }
                      ],
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "${openVotesPercent.toStringAsFixed(0)}%",
                      style: context.textTheme.labelLarge?.copyWith(
                        color: AppColors.limeGreen,
                      ),
                    ),
                  ],
                ),
              },
              if (isAllowedToVote) ...{
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: WButton(
                          loadingWidget: const CupertinoActivityIndicator(color: AppColors.amaranth),
                          onTap: () {
                            final isAuthed = context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated;
                            if (isAuthed) {
                              showCustomAdaptiveDialog(
                                context,
                                title: context.readLocalize(NavigatorLocaleKeys.do_you_confirm),
                                description: context.readLocalize(NavigatorLocaleKeys.dont_forget_others_will_be_affected),
                                confirmText: context.readLocalize(NavigatorLocaleKeys.confirm),
                                onConfirm: () {
                                  tappedButton = 0;
                                  context.read<FuelBloc>().add(
                                        SendOpenClosedStatusEvent(
                                          isOpen: false,
                                          id: widget.id,
                                          onSuccess: () {
                                            context.showPopUp(
                                              context,
                                              PopUpStatus.success,
                                              message: context.readLocalize(NavigatorLocaleKeys.successfully_sent),
                                            );
                                            tappedButton = -1;
                                          },
                                          onError: (String value) {
                                            context.showPopUp(context, PopUpStatus.failure, message: value);
                                            tappedButton = -1;
                                          },
                                        ),
                                      );
                                },
                              );
                            } else {
                              showLoginSheet(
                                context,
                                onConfirm: () {
                                  context.read<AuthenticationBloc>().add(CallLoginEvent());
                                  // Navigator.of(context)
                                  //     .push(MaterialWithModalsPageRoute(builder: (context) => const SignInPage()));
                                },
                              );
                            }
                          },
                          height: 32,
                          isLoading: tappedButton == 0 && widget.isOpenCloseLoading.isInProgress,
                          margin: const EdgeInsets.only(right: 8),
                          text: context.localize(NavigatorLocaleKeys.closed),
                          textColor: AppColors.amaranth,
                          color: AppColors.amaranth.withOpacity(0.12),
                          rippleColor: AppColors.amaranth.withAlpha(30),
                        ),
                      ),
                      Expanded(
                        child: WButton(
                          loadingWidget: const CupertinoActivityIndicator(color: AppColors.limeGreen),
                          onTap: () {
                            final isAuthed = context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated;
                            if (isAuthed) {
                              showCustomAdaptiveDialog(
                                context,
                                title: context.readLocalize(NavigatorLocaleKeys.do_you_confirm),
                                description: context.readLocalize(NavigatorLocaleKeys.dont_forget_others_will_be_affected),
                                confirmText: context.readLocalize(NavigatorLocaleKeys.confirm),
                                onConfirm: () {
                                  tappedButton = 1;
                                  context.read<FuelBloc>().add(
                                        SendOpenClosedStatusEvent(
                                          isOpen: true,
                                          id: widget.id,
                                          onSuccess: () {
                                            context.showPopUp(
                                              context,
                                              PopUpStatus.success,
                                              message: context.readLocalize(NavigatorLocaleKeys.successfully_sent),
                                            );
                                            tappedButton = -1;
                                          },
                                          onError: (String value) {
                                            context.showPopUp(context, PopUpStatus.failure, message: value);
                                            tappedButton = -1;
                                          },
                                        ),
                                      );
                                },
                              );
                            } else {
                              showLoginSheet(
                                context,
                                onConfirm: () {
                                  context.read<AuthenticationBloc>().add(CallLoginEvent());
                                  // Navigator.of(context)
                                  //     .push(MaterialWithModalsPageRoute(builder: (context) => const SignInPage()));
                                },
                              );
                            }
                          },
                          height: 32,
                          isLoading: tappedButton == 1 && widget.isOpenCloseLoading.isInProgress,
                          margin: const EdgeInsets.only(right: 8),
                          text: context.localize(NavigatorLocaleKeys.open),
                          textColor: AppColors.limeGreen,
                          color: AppColors.limeGreen.withOpacity(0.12),
                          rippleColor: AppColors.limeGreen.withAlpha(30),
                        ),
                      ),
                    ],
                  ),
                ),
              }
            ],
          ),
        ),
      ),
    );
  }

  String remainingTime(BuildContext context) {
    final seconds = leftSeconds;
    if (seconds <= 0) return "0 ${context.watchLocalize(MyFunctions.getMinutesDueToQuantity(0))}";
    int minutes = seconds ~/ 60;
    if (minutes < 60) {
      return "$minutes ${context.watchLocalize(MyFunctions.getMinutesDueToQuantity(minutes))}";
    } else {
      int hours = minutes ~/ 60;
      return "$hours ${context.watchLocalize(MyFunctions.getHoursDueToQuantity(hours))}";
    }
  }

  String formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number ~/ 1000000)}M';
    } else if (number >= 1000) {
      return '${(number ~/ 1000)}K';
    } else if (number >= 100) {
      return '$number';
    } else {
      return number.toString();
    }
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }
}
