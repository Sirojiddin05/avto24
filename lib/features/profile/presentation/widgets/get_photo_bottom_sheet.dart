import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:image_picker/image_picker.dart';

class GetPhotoSheet extends StatefulWidget {
  const GetPhotoSheet({super.key});

  @override
  State<GetPhotoSheet> createState() => _GetPhotoSheetState();
}

class _GetPhotoSheetState extends State<GetPhotoSheet> {
  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.change_profile_photo)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
              child: Row(
                children: [
                  Expanded(
                    child: WCustomTappableButton(
                      onTap: () {
                        ImagePicker().pickImage(source: ImageSource.camera).then((value) {
                          if (value != null) {
                            Navigator.pop(context, value.path);
                          }
                        });
                      },
                      borderRadius: BorderRadius.circular(8),
                      rippleColor: context.theme.primaryColor.withAlpha(50),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          border: Border.all(width: 1, color: AppColors.fieldBorderZircon),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                              AppIcons.camera,
                              color: context.theme.primaryColor,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.localize(NavigatorLocaleKeys.camera),
                              style: context.textTheme.titleLarge?.copyWith(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: WCustomTappableButton(
                      onTap: () {
                        ImagePicker().pickImage(source: ImageSource.gallery).then((value) {
                          if (value != null) {
                            Navigator.pop(context, value.path);
                          }
                        });
                      },
                      borderRadius: BorderRadius.circular(8),
                      rippleColor: context.theme.primaryColor.withAlpha(50),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          border: Border.all(width: 1, color: AppColors.fieldBorderZircon),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                              AppIcons.imageSquare,
                              color: context.theme.primaryColor,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.localize(NavigatorLocaleKeys.gallery),
                              style: context.textTheme.titleLarge?.copyWith(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
