import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/enums/static_pages_enum.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/core/util/url_launch.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/blocs/static_page/static_page_bloc.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/remove_overscroll_indicator.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/bottom_sheet_header.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class StaticPage extends StatefulWidget {
  final String title;
  final StaticPagesEnum page;
  const StaticPage({required this.title, required this.page, super.key});

  @override
  State<StaticPage> createState() => _StaticPageState();
}

class _StaticPageState extends State<StaticPage> {
  late StaticPageBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = StaticPageBloc()
      ..add(GetSingleStaticPageEvent(type: widget.page.type));
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
          systemNavigationBarColor: Color(0xffEEF0F2)),
      child: BlocProvider.value(
        value: bloc,
        child: Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(12),
                topLeft: Radius.circular(12),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BottomSheetHeader(
                  title: widget.title,
                  hasArrowLeft: false,
                ),
                Expanded(
                  child: BlocBuilder<StaticPageBloc, StaticPageState>(
                    builder: (context, state) {
                      if (state.status.isInProgress) {
                        return const Center(
                            child: CircularProgressIndicator.adaptive());
                      } else if (state.status.isSuccess) {
                        return Padding(
                          padding: const EdgeInsets.all(12),
                          child: Scrollbar(
                            radius: const Radius.circular(20),
                            thickness: 8,
                            child: RemoveOverscrollIndicator(
                              child: SingleChildScrollView(
                                  physics: const ClampingScrollPhysics(),
                                  child: SelectionArea(
                                    child: HtmlWidget(
                                        state.staticPageDetailEntity.content,
                                        onTapUrl: (url) {
                                      UrlLauncher.getUrl(url);
                                      return true;
                                    }),
                                  )),
                            ),
                          ),
                        );
                      } else {
                        return Center(
                            child: Text(LocaleKeys.some_thing_went_wrong.tr()
                                // context
                                //   .read<LocaleBloc>()
                                //   .state
                                //   .localeEntity
                                //   .somethingWentWrong
                                ));
                      }
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
