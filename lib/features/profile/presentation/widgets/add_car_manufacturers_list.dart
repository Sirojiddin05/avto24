import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/error_state_text.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/search_text_field.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/add_car_bloc/add_car_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/manufacturers_bloc/manufacturers_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/models_bloc/models_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/manufacturer_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class AddCarManufacturersList extends StatefulWidget {
  const AddCarManufacturersList({super.key});

  @override
  State<AddCarManufacturersList> createState() => _AddCarManufacturersListState();
}

class _AddCarManufacturersListState extends State<AddCarManufacturersList> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WKeyboardDismisser(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: BlocProvider.value(
              value: context.read<LanguageBloc>(),
              child: SearchField(
                searchIcon: AppConstants.icons.searchLong,
                package: AppConstants.packageImage,
                onChanged: (v) {
                  context.read<ManufacturersBloc>().add(SearchManufacturers(v));
                },
              ),
            ),
          ),
          BlocBuilder<ManufacturersBloc, ManufacturersState>(
            buildWhen: (o, n) => o.getManufacturers != n.getManufacturers,
            builder: (context, state) {
              if (state.getManufacturers.isInitial) {
                context.read<ManufacturersBloc>().add(GetManufacturers());
              }
              if (state.getManufacturers.isInProgress) {
                return const Expanded(
                  child: Center(child: CircularProgressIndicator.adaptive()),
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
                  child: Paginator(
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
                      return ManufacturerItem(
                        package: manufacturer.id == 0 ? AppConstants.packageImage : '',
                        onTap: () {
                          context.read<ModelsBloc>().add(SetManufacturerId(manufacturer.id));
                          context.read<AddCarBloc>().add(SetManufacturer(manufacturer));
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
                    padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 16),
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
