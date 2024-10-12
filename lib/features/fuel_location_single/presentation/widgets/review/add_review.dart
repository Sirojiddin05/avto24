import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/activity_indicator.dart';
import 'package:i_watt_app/core/util/enums/pop_up_status.dart';
import 'package:i_watt_app/core/util/enums/static_pages_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/extensions/extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_check_box.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_company_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/anonym_checkbox.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/custom_default_field.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/custom_star_rating.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/default_bottomsheet.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/media_item.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/profile_items_divider.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/shake.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/sure_leave_dialog.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/w_appbar.dart';
import 'package:image_picker/image_picker.dart';

class AddReviewToCompanyProductPage extends StatefulWidget {
  const AddReviewToCompanyProductPage({
    Key? key,
    required this.isCompany,
    this.isVerified = false,
    this.rating,
    this.isPrivate,
    this.type,
    required this.parentContext,
    // required this.companyDetail,
    required this.whenAdded,
  }) : super(key: key);

  final bool isCompany;
  final bool? isVerified;
  final bool? isPrivate;
  final int? type;
  final int? rating;
  final BuildContext parentContext;
  // final CompanyDetailEntity companyDetail;
  final Function(ReviewEntity review) whenAdded;

  @override
  State<AddReviewToCompanyProductPage> createState() =>
      _AddReviewToCompanyProductPageState();
}

class _AddReviewToCompanyProductPageState
    extends State<AddReviewToCompanyProductPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController controller = TextEditingController();
  bool isAnonymous = false;
  bool hasError = false;
  double percent = 0.0;

  late ValueNotifier<int> ratingChanger;
  late AnimationController animationController;
  late ReviewBloc reviewBloc;
  late FocusNode focusNode;
  late GlobalKey<CustomShakeWidgetState> shakeStateComment;
  late GlobalKey<CustomShakeWidgetState> shakeStateRating;

  @override
  void initState() {
    super.initState();
    ratingChanger = ValueNotifier(widget.rating ?? 0);
    focusNode = FocusNode();
    animationController = AnimationController(vsync: this);
    shakeStateComment = GlobalKey();
    shakeStateRating = GlobalKey();
    reviewBloc = ReviewBloc();
    controller.addListener(updatePercent);
  }

  @override
  void dispose() {
    focusNode.dispose();
    StorageRepository.putBool(key: AppConstants.REVIEW_SHAKING, value: true);
    controller.removeListener(updatePercent);
    super.dispose();
  }

  /// --- Methods ---
  void showIosPickImageBottomSheet() => showCupertinoModalPopup(
        context: context,
        builder: (_) {
          return CupertinoActionSheet(
            title: Text("Choose action"
                // widget.localeBloc.state.localeEntity.chooseAction
                ),
            actions: [
              CupertinoActionSheetAction(
                child: Text("Open camera"
                    // widget.localeBloc.state.localeEntity.openCamera
                    ),
                onPressed: () {
                  reviewBloc.add(GetMedia(
                      mediaSource: ImageSource.camera,
                      videoExceedAlert: "Размер видео должен быть меньше 30 МБ"
                      // widget.localeBloc.state.localeEntity.videoExceedAlert,
                      ));
                  Navigator.of(context).pop();
                },
              ),
              CupertinoActionSheetAction(
                child: Text("Gallery"
                    // widget.localeBloc.state.localeEntity.gallery
                    ),
                onPressed: () {
                  reviewBloc.add(GetMedia(
                      mediaSource: ImageSource.gallery,
                      videoExceedAlert: "Размер видео должен быть меньше 30 МБ"
                      // widget.localeBloc.state.localeEntity.videoExceedAlert,
                      ));
                  Navigator.of(context).pop();
                },
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () {
                setState(() {});
                Navigator.of(context).pop();
              },
              isDefaultAction: true,
              child: Text("Cancel"
                  // widget.localeBloc.state.localeEntity.cancel
                  ),
            ),
          );
        },
      );

  void showAndroidPickImageBottomSheet() => showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.lavender,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (BuildContext _) {
        return DefaultBottomSheet(
            height: 140,
            appBar: const SizedBox(),
            body: Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: AppColors.componentShadow),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      TextButton(
                          onPressed: () {
                            reviewBloc.add(GetMedia(
                                mediaSource: ImageSource.camera,
                                videoExceedAlert:
                                    "Размер видео должен быть меньше 30 МБ"
                                // widget.localeBloc.state
                                //     .localeEntity.videoExceedAlert
                                ));
                            Navigator.of(_).pop();
                          },
                          child: Row(children: [
                            SvgPicture.asset(AppIcons.camera,
                                width: 24, height: 24),
                            const SizedBox(width: 12),
                            Text("Open camera",
                                // widget.localeBloc.state.localeEntity.openCamera,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(fontSize: 15))
                          ])),
                      const ProfileItemsDivider(indent: 50, height: 10),
                      TextButton(
                          onPressed: () {
                            print("object");

                            reviewBloc.add(GetMedia(
                                mediaSource: ImageSource.gallery,
                                videoExceedAlert:
                                    "Размер видео должен быть меньше 30 МБ"
                                //  widget.localeBloc.state
                                //     .localeEntity.videoExceedAlert,
                                ));
                            Navigator.of(_).pop();
                          },
                          child: Row(children: [
                            SvgPicture.asset(AppIcons.gallery,
                                width: 24, height: 24),
                            const SizedBox(width: 12),
                            Text("Gallery",
                                // widget.localeBloc.state.localeEntity.gallery,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(fontSize: 15))
                          ]))
                    ])));
      });

  String pickImage(BuildContext context) {
    if (Platform.isIOS) {
      showIosPickImageBottomSheet();
    } else {
      showAndroidPickImageBottomSheet();
    }
    return "";
  }

  void onTapImageIcon(ReviewState state) {
    if (state.getMediaState != FormzSubmissionStatus.inProgress) {
      if (state.mediaEntities.length < 5) {
        pickImage(context);
        FocusScope.of(context).unfocus();
      } else {
        HapticFeedback.lightImpact();
        // context.read<ShowPopUpBloc>().add(ShowPopUp(
        //     message: widget.localeBloc.state.localeEntity.mediaOverTaken,
        //     status: PopStatus.warning));
      }
    }
  }

  void updatePercent() {
    setState(() {
      if (controller.text.length > 85) {
        percent = 100.0;
      } else {
        percent =
            (controller.text.length / 85) * 100 + (ratingChanger.value / 5) * 0;
      }
    });
  }

  /// --- Widgets ---

  Widget get progress => SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          value: percent / 100,
          valueColor:
              const AlwaysStoppedAnimation<Color>(AppColors.dodgerBlue1),
          backgroundColor: AppColors.dodgerBlue1.withOpacity(.1),
          strokeWidth: 3,
        ),
      );

  Widget getMediaStatusLoader(bool isLoading) => isLoading
      ? const ActivityIndicator(color: AppColors.transparent)
      : const SizedBox();

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: reviewBloc,
      child: BlocBuilder<ReviewBloc, ReviewState>(
        builder: (_, state) {
          return WKeyboardDismisser(
            child: Stack(children: [
              Scaffold(
                appBar: WAppBar(
                  boxShadow: const [],
                  hasUnderline: true,
                  title: "Sharh qoldirish",
                  // widget.localeBloc.state.localeEntity.leaveReview,
                  titleStyle: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                      fontFamily: 'Roboto'),
                  hasBackButton: false,
                  childWithButton: WScaleAnimation(
                    onTap: () {
                      if (controller.text.isNotEmpty ||
                          state.mediaEntities.isNotEmpty) {
                        showCupertinoDialog(
                          context: context,
                          builder: (c) {
                            return SureLeaveDialog(
                              onTapYes: () {
                                Navigator.pop(c);
                                Navigator.pop(context, 'cancel');
                              },
                            );
                          },
                        );
                      } else {
                        Navigator.pop(context, 'cancel');
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      child: Text(
                        "Cancel",
                        // widget.localeBloc.state.localeEntity.cancel,
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                            color: AppColors.dodgerBlue1,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Roboto'),
                      ),
                    ),
                  ),
                  extraActions: [
                    WScaleAnimation(
                      onTap: () => context.openStaticPage(
                        title: "Sharh qoldirish",
                        // widget
                        //     .localeBloc.state.localeEntity.leaveReview,
                        page: StaticPagesEnum.sharhEvaluateRules,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: SvgPicture.asset(
                          AppIcons.infoCircle,
                          height: 20,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    )
                  ],
                ),
                body: Column(
                  children: [
                    Expanded(
                        child: GestureDetector(
                            onTap: () {
                              if (!focusNode.hasFocus) {
                                focusNode.requestFocus();
                              }
                            },
                            child: SingleChildScrollView(
                                child: Padding(
                                    padding: const EdgeInsets.all(0),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: Row(
                                              children: [
                                                Container(
                                                  height: 40,
                                                  width: 40,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: AppColors.white
                                                            .withOpacity(.3)),
                                                  ),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          // widget.isCompany
                                                          //     ?
                                                          "https://cdn.commeta.uz/media/uploaded/2023/10/05/Screenshot_62_1.png",
                                                      // widget.companyDetail
                                                      //     .brandLogo.original,
                                                      // : widget.product.image
                                                      //     .original,
                                                      fit: BoxFit.cover,
                                                      errorWidget: (context,
                                                          url, error) {
                                                        return Image.asset(
                                                            AppImages
                                                                .defCompLogo);
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      // if (!widget.isCompany)
                                                      //   Text(
                                                      //     widget.product.name,
                                                      //     style: Theme.of(context)
                                                      //         .textTheme
                                                      //         .labelLarge!
                                                      //         .copyWith(
                                                      //           fontWeight:
                                                      //               FontWeight
                                                      //                   .w600,
                                                      //           letterSpacing: 0,
                                                      //         ),
                                                      //     maxLines: 1,
                                                      //     overflow: TextOverflow
                                                      //         .ellipsis,
                                                      //   ),
                                                      if (widget.isCompany)
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                "Besh qozon",
                                                                // widget
                                                                //     .companyDetail
                                                                //     .name,
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .titleMedium!
                                                                    .copyWith(
                                                                        fontSize:
                                                                            16,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        letterSpacing:
                                                                            0,
                                                                        fontFamily:
                                                                            'Roboto'),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 4),
                                                            if (widget
                                                                .isVerified!)
                                                              MyFunctions
                                                                  .getProTickIcon(
                                                                widget.type ??
                                                                    -1,
                                                              ),
                                                            const SizedBox(
                                                                width: 16),
                                                          ],
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Padding(
                                            padding: EdgeInsets.only(left: 16),
                                            child: CustomShakeWidget(
                                              key: shakeStateRating,
                                              duration: const Duration(
                                                  milliseconds: 300),
                                              shakeCount: 2,
                                              shakeOffset: 5,
                                              child: CustomStarRating(
                                                normalStar: SvgPicture.asset(
                                                    AppIcons.empty),
                                                selectedStar:
                                                    ValueListenableBuilder<int>(
                                                  valueListenable:
                                                      ratingChanger,
                                                  builder:
                                                      (BuildContext context,
                                                          int value,
                                                          Widget? child) {
                                                    return SvgPicture.asset(
                                                        value.fullRating());
                                                  },
                                                ),
                                                starsChanged:
                                                    (realStars, selectedStars) {
                                                  ratingChanger.value =
                                                      realStars.floor();
                                                },
                                                step: 1,
                                                defaultStars: ratingChanger
                                                    .value
                                                    .toDouble(),
                                                starMargin: 4,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          CustomShakeWidget(
                                              key: shakeStateComment,
                                              duration: const Duration(
                                                  milliseconds: 300),
                                              shakeCount: 2,
                                              shakeOffset: 5,
                                              child: CustomTextField(
                                                  textCapitalization:
                                                      TextCapitalization
                                                          .sentences,
                                                  autoFocus: true,
                                                  controller: controller,
                                                  focusNode: focusNode,
                                                  hasError: hasError,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge!
                                                      .copyWith(
                                                          fontFamily: "Roboto",
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: hasError
                                                              ? Colors.red
                                                              : null),
                                                  cursorColor:
                                                      AppColors.dodgerBlue1,
                                                  inputDecoration:
                                                      const InputDecoration(
                                                          enabledBorder:
                                                              InputBorder.none,
                                                          focusedBorder:
                                                              InputBorder.none,
                                                          border:
                                                              InputBorder.none),
                                                  onChanged: (v) {
                                                    hasError = false;
                                                    setState(() {});
                                                  }))
                                        ]))))),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                            height: state.mediaEntities.isNotEmpty ? 104 : 0,
                            child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(children: [
                                  ...List.generate(
                                      state.mediaEntities.length,
                                      (index) => MediaItem(
                                          item: state.mediaEntities[index],
                                          index: index,
                                          reviewBloc: reviewBloc)),
                                  const SizedBox(width: 20),
                                  getMediaStatusLoader(
                                      state.getMediaState.isInProgress)
                                ]))),
                        Container(
                          margin:
                              EdgeInsets.only(bottom: context.padding.bottom),
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.scaffoldBackground,
                            border: Border(
                              top: BorderSide(
                                  width: 1, color: AppColors.disableButton),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                  decoration: BoxDecoration(
                                      color:
                                          AppColors.dodgerBlue1.withOpacity(.1),
                                      borderRadius:
                                          const BorderRadius.horizontal(
                                              right:
                                                  Radius.elliptical(10, 30))),
                                  child: WScaleAnimation(
                                      onTap: () => onTapImageIcon(state),
                                      child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 12),
                                          child: SvgPicture.asset(
                                              AppIcons.addMedia)))),
                              const SizedBox(width: 15),
                              AnonymCheckbox(
                                isChecked: isAnonymous,
                                onChanged: (value) {
                                  setState(() {
                                    isAnonymous = value;
                                  });
                                },
                                label: 'Anonim tarzda'
                                // context
                                //     .watch<LocaleBloc>()
                                //     .state
                                //     .localeEntity
                                //     .anonym
                                ,
                              ),
                              const Spacer(),
                              progress,
                              if (state.addNewReviewStatus ==
                                  FormzSubmissionStatus.inProgress)
                                const SizedBox(width: 22),
                              state.addNewReviewStatus ==
                                      FormzSubmissionStatus.inProgress
                                  ? Padding(
                                      padding: EdgeInsets.only(right: 42),
                                      child: CupertinoActivityIndicator(
                                        color: AppColors.dodgerBlue1,
                                        radius: 10,
                                      ),
                                    )
                                  : WScaleAnimation(
                                      onTap: () {
                                        if (controller.text.length < 85
                                            // widget.companyDetail
                                            //     .allowedReviewCharacter
                                            ) {
                                          HapticFeedback.heavyImpact();
                                          shakeStateComment.currentState!
                                              .shake();
                                          if (controller.text.length < 85
                                              // widget.companyDetail
                                              //     .allowedReviewCharacter
                                              ) {
                                            hasError = true;
                                            setState(() {});
                                          }
                                          context.showPopUp(
                                              context, PopUpStatus.failure,
                                              message:
                                                  "Напишите не менее 85 символов"
                                              // widget.localeBloc.state
                                              //     .localeEntity.allowedCharacter
                                              //     .replaceAll("{count}",
                                              //         "${widget.companyDetail.allowedReviewCharacter}"),
                                              );
                                          FocusScope.of(context).requestFocus();
                                        } else if (ratingChanger.value == 0) {
                                          HapticFeedback.heavyImpact();
                                          shakeStateRating.currentState!
                                              .shake();
                                          context.showPopUp(
                                            context, PopUpStatus.failure,
                                            message:
                                                "Пожалуйста, оцените компанию",
                                            // widget.localeBloc.state
                                            //     .rateMandatory
                                          );
                                        } else {
                                          String originalText = controller.text;
                                          String modifiedText = originalText
                                              .replaceAll(RegExp('\\s+'), ' ');
                                          reviewBloc.add(AddNewReviewEvent(
                                            id:
                                                // widget.isCompany
                                                //     ?
                                                "e2274a61-216f-4faa-9fdd-7e8f8dfd337c",
                                            // widget.companyDetail.id
                                            // : widget.product.id,
                                            comment: modifiedText,
                                            rating: ratingChanger.value,
                                            isCompany: widget.isCompany,
                                            isProduct: !widget.isCompany,
                                            mediaList: state.mediaEntities,
                                            reviewCompany: ReviewCompanyEntity(
                                              id: "e2274a61-216f-4faa-9fdd-7e8f8dfd337c",
                                              // widget.companyDetail.id,
                                              name: "Besh qozon",
                                              // widget.companyDetail.name,
                                              slug: "besh-qozon",
                                              // widget.companyDetail.slug,
                                              // brandLogo: widget
                                              //     .companyDetail.brandLogo
                                            ),

                                            onSuccess: (ReviewEntity newReview,
                                                int userReviewCount) {
                                              widget.whenAdded(newReview);

                                              context.showPopUp(
                                                  context, PopUpStatus.success,
                                                  message:
                                                      "Отзыв отправлен на модерацию и ожидает одобрения модератора!"
                                                  // widget
                                                  //     .localeBloc
                                                  //     .state
                                                  //     .localeEntity
                                                  //     .reviewSuccessfullyUploaded
                                                  );
                                              Future.delayed(
                                                  const Duration(
                                                      milliseconds: 600), () {
                                                Navigator.pop(context);
                                              });
                                            },
                                            onError: (errorKey) {
                                              context.showPopUp(
                                                  context, PopUpStatus.failure,
                                                  message:
                                                      "На одну компанию в 24 часа можно оставить отзыв только один раз"
                                                  //  widget
                                                  //     .localeBloc
                                                  //     .state
                                                  //     .localeEntity
                                                  //     .companyReviewThrottled24h,
                                                  );
                                            },
                                            onMediaUploadError:
                                                (String errorKey) {
                                              context.showPopUp(
                                                  context, PopUpStatus.failure,
                                                  message: ""
                                                      // widget.localeBloc
                                                      //             .state.localeJson[
                                                      //         errorKey]
                                                      ??
                                                      errorKey);
                                            },
                                            isAnonymous: isAnonymous,
                                            // user: ReviewUserEntity(id: ""),
                                          ));
                                        }
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                        child: Text(
                                          "Save",
                                          // widget.localeBloc.state
                                          //     .localeEntity.save,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                  letterSpacing: 0,
                                                  color: AppColors.dodgerBlue1,
                                                  fontFamily: 'Roboto'),
                                        ),
                                      ),
                                    )
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              if (state.addNewReviewStatus == FormzSubmissionStatus.inProgress)
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.3),
                    child: Center(
                      child: CupertinoActivityIndicator(
                        color: AppColors.dodgerBlue1,
                        radius: 10,
                      ),
                    ),
                  ),
                ),
            ]),
          );
        },
      ),
    );
  }
}
