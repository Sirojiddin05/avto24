// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:i_watt_app/core/util/enums/map_styles_enum.dart';
// import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
// import 'package:i_watt_app/features/common/presentation/widgets/sheet_header_widget.dart';
// import 'package:i_watt_app/features/common/presentation/widgets/sheet_wrapper.dart';
// import 'package:i_watt_app/features/common/presentation/widgets/w_radio_tile.dart';
// import 'package:i_watt_app/features/profile/presentation/blocs/map_style_bloc/map_style_bloc.dart';
// import 'package:i_watt_app/generated/locale_keys.g.dart';

// class MapStylesBottomSheet extends StatefulWidget {
//   const MapStylesBottomSheet({super.key});

//   @override
//   State<MapStylesBottomSheet> createState() => _MapStylesBottomSheetState();
// }

// class _MapStylesBottomSheetState extends State<MapStylesBottomSheet> {
//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion(
//       value: SystemUiOverlayStyle.light.copyWith(
//         systemNavigationBarColor: context.themedColors.whiteToCyprus,
//       ),
//       child: SheetWrapper(
//         color: context.colorScheme.surface,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SheetHeaderWidget(title: LocaleKeys.map_style.tr()),
//             BlocBuilder<MapStyleBloc, MapStyleState>(
//               builder: (context, state) {
//                 const mapStyles = MapStylesEnum.values;
//                 return Flexible(
//                   child: ListView.separated(
//                     padding: EdgeInsets.only(bottom: context.padding.bottom + 12),
//                     physics: const BouncingScrollPhysics(),
//                     shrinkWrap: true,
//                     itemCount: mapStyles.length,
//                     itemBuilder: (context, index) {
//                       return 
//                       WRadioTile(
//                         onChanged: (v) {
//                           if (v != state.mapStyle) {
//                             context.read<MapStyleBloc>().add(
//                                   SetMapStylesEvent(
//                                     mapStyles[index],
//                                   ),
//                                 );
//                             Navigator.pop(context);
//                           }
//                         },
//                         value: mapStyles[index],
//                         groupValue: state.mapStyle,
//                         icon: Container(
//                           width: 98,
//                           height: 58,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           clipBehavior: Clip.hardEdge,
//                           child: Image.asset(mapStyles[index].image),
//                         ),
//                         title: mapStyles[index].name,
//                       );
//                     },
//                     separatorBuilder: (context, index) {
//                       return Divider(
//                         indent: 126,
//                         color: context.theme.dividerColor,
//                         height: 1,
//                         thickness: 1,
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
