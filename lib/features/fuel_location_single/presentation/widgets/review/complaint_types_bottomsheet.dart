// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:keyboard_dismisser/keyboard_dismisser.dart';

// enum ComplaintTypesEnum {
//   review('review'),
//   reviewMedia('reviewmedia'),
//   company('company'),
//   companyMedia('companymedia'),
//   moderator('review'),
//   product('product');

//   const ComplaintTypesEnum(this.type);

//   final String type;
// }

// class ComplaintTypesBottomSheet extends StatefulWidget {
//   const ComplaintTypesBottomSheet({
//     Key? key,
//     required this.complaintType,
//     required this.objectId,
//     required this.objectType,
//     this.userId = '',
//   }) : super(key: key);
//   final ComplaintTypesEnum complaintType;
//   final String objectId;
//   final String objectType;
//   final String userId;

//   @override
//   State<ComplaintTypesBottomSheet> createState() =>
//       _ComplaintTypesBottomSheetState();
// }

// class _ComplaintTypesBottomSheetState extends State<ComplaintTypesBottomSheet> {
//   String selectedValue = '';
//   bool showTextField = false;
//   late TextEditingController textController;
//   late FocusNode focusNode = FocusNode();
//   ValueNotifier<bool> isDisabled = ValueNotifier(true);
//   late ComplaintBloc _complaintBloc;

//   @override
//   void initState() {
//     super.initState();
//     _complaintBloc = ComplaintBloc();
//     getComplaintList();
//     textController = TextEditingController()
//       ..addListener(() {
//         if (showTextField) {
//           isDisabled.value = textController.text.trim().length < 5;
//         }
//       });
//   }

//   void checkFocus() {
//     if (focusNode.hasFocus) {
//       focusNode.unfocus();
//     }
//   }

//   @override
//   void dispose() {
//     _complaintBloc.close();
//     textController.dispose();
//     focusNode.dispose();
//     super.dispose();
//   }

//   void getComplaintList() {
//     if (widget.complaintType == ComplaintTypesEnum.moderator) {
//       _complaintBloc.add(GetComplaintTypeListEvent(
//           complaintType: widget.complaintType.type, complaintFor: "moderator"));
//     } else {
//       _complaintBloc.add(
//           GetComplaintTypeListEvent(complaintType: widget.complaintType.type));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//         value: _complaintBloc,
//         child: BlocBuilder<ComplaintBloc, ComplaintState>(
//             builder: (context, state) {
//           return KeyboardDismisser(
//               child: Padding(
//                   padding: const EdgeInsets.only(top: 60),
//                   child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         CommonBottomSheetHeader(
//                             title: context
//                                 .read<LocaleBloc>()
//                                 .state
//                                 .localeEntity
//                                 .chooseComplaintType),
//                         Flexible(
//                           child: Container(
//                               padding: MediaQuery.of(context).viewInsets,
//                               decoration:
//                                   const BoxDecoration(color: AppColors.white),
//                               child: ListView(shrinkWrap: true, children: [
//                                 const Divider(
//                                     color: AppColors.dividerColor, height: 1),
//                                 if (state
//                                     .complaintTypeListStatus.isSuccess) ...{
//                                   ListView.separated(
//                                     shrinkWrap: true,
//                                     physics:
//                                         const NeverScrollableScrollPhysics(),
//                                     itemCount:
//                                         state.complaintTypeList.length + 2,
//                                     padding: const EdgeInsets.only(
//                                         left: 16, bottom: 16),
//                                     itemBuilder: (context, index) {
//                                       if (index <
//                                           state.complaintTypeList.length) {
//                                         return WRadioTile(
//                                           title: state
//                                               .complaintTypeList[index].name,
//                                           value:
//                                               state.complaintTypeList[index].id,
//                                           onTap: () {
//                                             setState(() {
//                                               selectedValue = state
//                                                   .complaintTypeList[index].id;
//                                               showTextField = false;
//                                               isDisabled.value = false;
//                                             });
//                                             checkFocus();
//                                           },
//                                           selectedVal: selectedValue,
//                                         );
//                                       } else if (index ==
//                                           state.complaintTypeList.length) {
//                                         return WRadioTile(
//                                           title: context
//                                               .watch<LocaleBloc>()
//                                               .state
//                                               .localeEntity
//                                               .other,
//                                           value: '-',
//                                           onTap: () {
//                                             setState(() {
//                                               selectedValue = '-';
//                                               showTextField = true;
//                                               focusNode.requestFocus();
//                                               isDisabled.value = textController
//                                                       .text
//                                                       .trim()
//                                                       .length <
//                                                   5;
//                                             });
//                                           },
//                                           selectedVal: selectedValue,
//                                         );
//                                       } else {
//                                         return Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               if (showTextField) ...{
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           left: 8,
//                                                           top: 8,
//                                                           bottom: 8),
//                                                   child: AnimatedSwitcher(
//                                                     duration: const Duration(
//                                                         milliseconds: 300),
//                                                     child: Text(
//                                                         context
//                                                             .watch<LocaleBloc>()
//                                                             .state
//                                                             .localeEntity
//                                                             .reason,
//                                                         style: context.textTheme
//                                                             .titleSmall),
//                                                   ),
//                                                 ),
//                                               },
//                                               AnimatedContainer(
//                                                   duration: const Duration(
//                                                       milliseconds: 300),
//                                                   width: showTextField
//                                                       ? double.maxFinite
//                                                       : 0,
//                                                   height:
//                                                       showTextField ? 120 : 0,
//                                                   margin: const EdgeInsets.only(
//                                                       left: 8, right: 16),
//                                                   padding:
//                                                       const EdgeInsets.all(11),
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(
//                                                         color:
//                                                             AppColors.mainBlue),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             8),
//                                                   ),
//                                                   child: WTextField(
//                                                       maxLines: 4,
//                                                       focusNode: focusNode,
//                                                       scrollPadding:
//                                                           EdgeInsets.only(
//                                                               bottom: MediaQuery
//                                                                       .of(
//                                                                           context)
//                                                                   .viewInsets
//                                                                   .bottom),
//                                                       controller:
//                                                           textController,
//                                                       inputDecoration:
//                                                           InputDecoration
//                                                               .collapsed(
//                                                         hintText: context
//                                                             .watch<LocaleBloc>()
//                                                             .state
//                                                             .localeEntity
//                                                             .writeReason,
//                                                       ),
//                                                       onChanged:
//                                                           (String value) {}))
//                                             ]);
//                                       }
//                                     },
//                                     separatorBuilder: (context, index) =>
//                                         const Divider(
//                                       color: AppColors.dividerColor,
//                                       indent: 40,
//                                       height: 1,
//                                     ),
//                                   ),
//                                 } else if (state
//                                     .complaintTypeListStatus.isFailure) ...{
//                                   const SizedBox(
//                                     height: 200,
//                                     width: double.maxFinite,
//                                     child: ErrorCaseWidget(),
//                                   ),
//                                 } else ...{
//                                   const SizedBox(
//                                     height: 120,
//                                     child: ComplaintBottomSheetShimmer(),
//                                   ),
//                                 },
//                                 ValueListenableBuilder(
//                                     valueListenable: isDisabled,
//                                     builder: (_, change, __) {
//                                       return WButton(
//                                         isLoading: state
//                                             .createComplaintStatus.isInProgress,
//                                         onTap: () {
//                                           context.read<ComplaintBloc>().add(
//                                               CreateComplaintEvent(
//                                                   onSuccess: () {
//                                                     context.showPopUp(
//                                                       status:
//                                                           PopUpStatus.success,
//                                                       message: context
//                                                           .read<LocaleBloc>()
//                                                           .state
//                                                           .localeEntity
//                                                           .complaintSuccessfullySent,
//                                                     );
//                                                     context
//                                                         .read<ProfileBloc>()
//                                                         .add(
//                                                             ChangeProfileDetailEvent(
//                                                                 change: const {
//                                                               'complaint': true
//                                                             }));
//                                                     Navigator.pop(context);
//                                                   },
//                                                   onError: (error) {
//                                                     context.showPopUp(
//                                                       status: PopUpStatus.error,
//                                                       message: error,
//                                                     );
//                                                     Navigator.pop(context);
//                                                   },
//                                                   complaintFor:
//                                                       widget.complaintType ==
//                                                               ComplaintTypesEnum
//                                                                   .moderator
//                                                           ? "moderator"
//                                                           : "",
//                                                   objectId: widget.objectId,
//                                                   complaintTypeId:
//                                                       selectedValue == '-'
//                                                           ? null
//                                                           : selectedValue,
//                                                   other: selectedValue == '-'
//                                                       ? textController.text
//                                                       : null,
//                                                   objectType:
//                                                       widget.objectType));
//                                         },
//                                         text: context
//                                             .watch<LocaleBloc>()
//                                             .state
//                                             .localeEntity
//                                             .send,
//                                         height: 44,
//                                         isDisabled: change,
//                                         margin: const EdgeInsets.fromLTRB(
//                                             16, 16, 16, 16),
//                                       );
//                                     }),
//                               ])),
//                         )
//                       ])));
//         }));
//   }
// }
