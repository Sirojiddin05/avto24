// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:avto_24_navigator_package/core/config/app_colors.dart';
//
//
// import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
// class SliverErrorCaseWidget extends StatelessWidget {
//   final Future<void> Function() onRefresh;
//   final Widget? image;
//   final String? title;
//   final String? description;
//   final Widget? nextChild;
//   final bool isWithPopButton;
//   const SliverErrorCaseWidget({
//     super.key,
//     required this.onRefresh,
//     this.image,
//     this.title,
//     this.description,
//     this.nextChild,
//     this.isWithPopButton = false,
//   });
//
//   /// --- Widgets ---
//
//   SliverToBoxAdapter popButton(BuildContext context) => SliverToBoxAdapter(
//       child: Align(
//           alignment: AlignmentDirectional.centerStart,
//           child: SafeArea(
//               child: IconButton(
//                   onPressed: () => Navigator.pop(context), icon: const Icon(Icons.chevron_left_sharp), iconSize: 40))));
//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator.adaptive(
//       onRefresh: () async {
//         HapticFeedback.heavyImpact();
//         onRefresh();
//       },
//       child: CustomScrollView(
//         slivers: [
//           if (isWithPopButton) popButton(context),
//           SliverFillRemaining(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 image ?? Image.asset(AppImages.networkError2, width: 60),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 12),
//                   child: Column(
//                     children: [
//                       Text(
//                         title ?? "Could not download",
//                         // context
//                         //     .read<LocaleBloc>()
//                         //     .state
//                         //     .localeEntity
//                         //     .couldNotDownload,
//                         textAlign: TextAlign.center,
//                         style: context.textTheme.titleLarge!.copyWith(
//                           fontSize: 20,
//                           fontWeight: FontWeight.w600,
//                           letterSpacing: 0,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       if (description != null)
//                         Text(
//                           description!,
//                           textAlign: TextAlign.center,
//                           style: context.textTheme.bodyMedium!.copyWith(
//                             color: AppColors.secondaryText,
//                           ),
//                         ),
//                       nextChild ?? const SizedBox.shrink(),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
