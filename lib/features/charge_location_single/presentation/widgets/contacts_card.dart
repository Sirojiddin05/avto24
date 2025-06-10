import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/contacts_card_row.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ContactsCard extends StatelessWidget {
  final String email;
  final String phone;
  final String website;
  final List<IdNameEntity> socialMedia;

  const ContactsCard({
    super.key,
    required this.email,
    required this.phone,
    required this.website,
    required this.socialMedia,
  });

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            // LocaleKeys.contacts.tr(),
            context.localize(NavigatorLocaleKeys.contacts),
            style: context.textTheme.headlineLarge,
          ),
          if (phone.isNotEmpty) ...{
            const SizedBox(height: 8),
            ContactsCardRow(
              package: AppConstants.packageImage,
              icon: AppConstants.icons.phoneFill,
              value: phone,
              hint: context.localize(NavigatorLocaleKeys.show_phone_number),
              onTap: () {
                launchUrlString(
                  'tel:$phone',
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
          },
          if (website.isNotEmpty) ...{
            const SizedBox(height: 16),
            ContactsCardRow(
              package: AppConstants.packageImage,
              icon: AppConstants.icons.globe,
              value: website,
              hint: context.localize(NavigatorLocaleKeys.show_web_address),
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: website));
                context.showPopUp(
                  context,
                  PopUpStatus.success,
                  message: context.readLocalize(NavigatorLocaleKeys.copied_to_clipboard),
                );
              },
            ),
          },
          if (email.isNotEmpty) ...{
            const SizedBox(height: 16),
            ContactsCardRow(
              package: AppConstants.packageImage,
              icon: AppConstants.icons.sms,
              value: email,
              hint: context.localize(NavigatorLocaleKeys.show_email),
              onTap: () {
                launchUrlString(
                  "mailto:$email",
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
          },
          if (socialMedia.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(color: AppColors.aliceBlue, height: 1),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 12,
              children: List.generate(
                socialMedia.length,
                (index) => WScaleAnimation(
                  onTap: () {
                    launchUrlString(socialMedia[index].name, mode: LaunchMode.externalApplication);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.solitude,
                    ),
                    child: SvgPicture.network(
                      socialMedia[index].icon,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
