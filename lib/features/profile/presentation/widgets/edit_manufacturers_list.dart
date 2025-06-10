import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';


import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/error_state_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/modal_sheet_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/edit_car_bloc/edit_car_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/manufacturers_bloc/manufacturers_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/models_bloc/models_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/custom_model_item_mark.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/manufacturer_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class EditManufacturersList extends StatefulWidget {
  const EditManufacturersList({super.key});

  @override
  State<EditManufacturersList> createState() => _EditManufacturersListState();
}

class _EditManufacturersListState extends State<EditManufacturersList> {
  @override
  Widget build(BuildContext context) {
    return SheetWrapper(
      child: Column(
        children: [
          ModalSheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.brand_capital)),
          BlocBuilder<ManufacturersBloc, ManufacturersState>(
            buildWhen: (o, n) => o.getManufacturers != n.getManufacturers,
            builder: (context, state) {
              if (state.getManufacturers.isInitial) {
                context.read<ManufacturersBloc>().add(GetManufacturers());
              }
              if (state.getManufacturers.isInProgress) {
                return const Expanded(
                  child: CircularProgressIndicator.adaptive(),
                );
              }
              if (state.getManufacturers.isSuccess) {
                if (state.manufacturers.isEmpty) {
                  return Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.center,
                      child: EmptyStateWidget(
                        package: AppConstants.packageImage,
                        title: context.localize(NavigatorLocaleKeys.nothing_found),
                        subtitle: context.localize(NavigatorLocaleKeys.nothing_found_to_your_request),
                        icon: AppConstants.images.searchEmpty,
                      ),
                    ),
                  );
                }
                return Expanded(
                  child: BlocBuilder<EditCarBloc, EditCarState>(
                    builder: (context, editState) {
                      return Paginator(
                        physics: const BouncingScrollPhysics(),
                        separatorBuilder: (context, index) {
                          return Builder(builder: (ctx) {
                            if (index + 1 < state.manufacturers.length) {
                              return Divider(
                                height: 0,
                                thickness: 1,
                                color: context.theme.dividerColor,
                                indent: 58,
                              );
                            }
                            return const SizedBox();
                          });
                        },
                        itemBuilder: (context, index) {
                          final manufacturer = state.manufacturers[index];
                          if (manufacturer.id == 0) {
                            return CustomModelItemMark(
                              title: manufacturer.name,
                              onTap: () {
                                context.read<EditCarBloc>().add(EditSetTemporaryManufacturer(manufacturer.id));
                              },
                              groupValue: editState.temporaryManufacturer,
                              value: manufacturer.id,
                              onModelChanged: (String value) {
                                // context.read<EditCarBloc>().add(EditSetCustomManufacturer(value));
                              },
                              customModel: '',
                              onManufacturerChanged: (String value) {
                                // context.read<EditCarBloc>().add(EditSetCustomManufacturer(value));
                              },
                              customManufacturer: '',
                            );
                          }
                          return ManufacturerItem(
                            package: manufacturer.id == 0 ? AppConstants.packageImage : '',
                            onTap: () {
                              context.read<ModelsBloc>().add(SetManufacturerId(manufacturer.id));
                              context.read<EditCarBloc>().add(EditSetTemporaryManufacturer(manufacturer.id));
                            },
                            title: manufacturer.name,
                            icon: manufacturer.id == 0 ? AppConstants.icons.question : manufacturer.icon,
                          );
                        },
                        itemCount: state.manufacturers.length,
                        paginatorStatus: state.getManufacturers,
                        fetchMoreFunction: () {
                          context.read<ManufacturersBloc>().add(GetMoreManufacturers());
                        },
                        hasMoreToFetch: state.fetchMore,
                        errorWidget: const SizedBox.shrink(),
                        padding: EdgeInsets.only(bottom: MediaQuery
                            .paddingOf(context)
                            .bottom + 16),
                      );
                    },
                  ),
                );
              }
              if (state.getManufacturers.isFailure) {
                return const ErrorStateTextWidget();
              }
              return const Spacer();
            },
          ),
        ],
      ),
    );
  }
}
