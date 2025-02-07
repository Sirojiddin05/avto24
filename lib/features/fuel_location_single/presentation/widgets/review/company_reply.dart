import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_image.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/complaint_types_bottomsheet.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class CompanyReply extends StatelessWidget {
  const CompanyReply({
    super.key,
    required this.companyId,
    required this.replyId,
    required this.logo,
    required this.title,
    required this.text,
    required this.type,
    required this.isPrivate,
    required this.verified,
  });

  final String companyId;
  final String replyId;
  final String logo;
  final String title;
  final String text;
  final int type;
  final bool isPrivate;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.solitude2,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WImage(
                width: 40,
                height: 40,
                borderRadius: BorderRadius.circular(20),
                imageUrl: logo,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: context.textTheme.titleMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0,
                              fontFamily: 'Roboto',
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 4),
                        if (verified) MyFunctions.getProTickIcon(type)
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.localize(NavigatorLocaleKeys.reacted),
                      // context.watch<LocaleBloc>().state.localeEntity.reacted
                      style: context.textTheme.labelMedium!.copyWith(
                        color: AppColors.shuttleGrey,
                        fontFamily: 'Roboto',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: .5,
                      ),
                    ),
                  ],
                ),
              ),
              // WScaleAnimation(
              //   onTap: () {
              // if (context
              //     .read<AuthenticationBloc>()
              //     .state
              //     .status
              //     .isAuthenticated)
              // {
              // HapticFeedback.heavyImpact();
              // showModalBottomSheet(
              //   context: context,
              //   useRootNavigator: true,
              //   isScrollControlled: true,
              //   backgroundColor: Colors.transparent,
              //   builder: (context) {
              //     return SizedBox();
              // ComplaintTypesBottomSheet(
              //   complaintType: ComplaintTypesEnum.company,
              //   objectId: replyId,
              //   objectType: 'review.review',
              // );
              //     },
              //   );
              // }
              // else {
              //   showCupertinoDialog(
              //     barrierDismissible: true,
              //     context: context,
              //     builder: (ctx) => AskAuthDialog(ctx),
              //   );
              // }
              // },
              // child: Container(
              //   width: 24,
              //   height: 24,
              //   padding: const EdgeInsets.all(4),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(4),
              //     color: AppColors.flagBg.withOpacity(.28),
              //   ),
              //   child: SvgPicture.asset(AppIcons.flag),
              // ),
              // ),
            ],
          ),
          if (text.isNotEmpty) ...{
            const SizedBox(height: 10),
            Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.tangaroa,
                letterSpacing: .25,
              ),
            ),
          }
        ],
      ),
    );
  }
}
