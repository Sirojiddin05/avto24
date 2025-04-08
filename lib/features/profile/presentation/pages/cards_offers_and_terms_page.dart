import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/url_launch.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/remove_overscroll_indicator.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/bottom_sheet_header.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/payments_bloc/payments_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class CardsOffersAndTermsPage extends StatefulWidget {
  const CardsOffersAndTermsPage({super.key});

  @override
  State<CardsOffersAndTermsPage> createState() => _CardsOffersAndTermsPageState();
}

class _CardsOffersAndTermsPageState extends State<CardsOffersAndTermsPage> {
  @override
  void initState() {
    super.initState();
    context.read<PaymentBloc>().add(GetCardsOffersAndTermsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: AnnotatedRegion(
        value: const SystemUiOverlayStyle(systemNavigationBarColor: Color(0xffEEF0F2)),
        child: Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(12),
                topLeft: Radius.circular(12),
              ),
            ),
            child: BlocBuilder<PaymentBloc, PaymentState>(
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BottomSheetHeader(
                      title: state.cardsOffersAndTerms.title,
                      hasArrowLeft: false,
                    ),
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          if (state.cardsOffersAndTermsStatus.isInProgress) {
                            return const Center(child: CircularProgressIndicator.adaptive());
                          } else if (state.cardsOffersAndTermsStatus.isSuccess) {
                            return Padding(
                              padding: const EdgeInsets.all(12),
                              child: Scrollbar(
                                radius: const Radius.circular(20),
                                thickness: 8,
                                child: RemoveOverscrollIndicator(
                                  child: SingleChildScrollView(
                                    physics: const ClampingScrollPhysics(),
                                    padding: EdgeInsets.only(bottom: context.padding.bottom),
                                    child: SelectionArea(
                                      child: HtmlWidget(
                                        state.cardsOffersAndTerms.content,
                                        onTapUrl: (url) {
                                          UrlLauncher.getUrl(url);
                                          return true;
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return Center(child: Text(context.localize(NavigatorLocaleKeys.some_thing_went_wrong)));
                          }
                        },
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
