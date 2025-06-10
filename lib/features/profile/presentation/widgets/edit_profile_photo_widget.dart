import 'dart:io';

import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/get_photo_bottom_sheet.dart';

class EditProfilePhotoWidget extends StatelessWidget {
  final String photo;
  final ValueChanged<String> onChanged;

  const EditProfilePhotoWidget({super.key, required this.photo, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          useRootNavigator: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(12),
            ),
          ),
          builder: (ctx) => const GetPhotoSheet(),
        ).then((value) {
          if (value is String) onChanged(value);
        });
      },
      child: SizedBox(
        width: 80,
        height: 80,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(90),
          child: Stack(
            children: [
              Positioned.fill(
                child: photo.startsWith('http') || photo.isEmpty
                    ? CachedNetworkImage(
                        fit: BoxFit.cover,
                        imageUrl: photo,
                        errorWidget: (context, url, error) {
                          return Container(
                            alignment: Alignment.center,
                            color: context.theme.dividerColor,
                            child: SvgPicture.asset(
                              AppConstants.icons.camera,
                              package: AppConstants.packageImage,
                            ),
                          );
                        },
                      )
                    : Image.file(File(photo), fit: BoxFit.cover),
              ),
              if (photo.isNotEmpty) Positioned.fill(child: ColoredBox(color: AppColors.nero.withOpacity(.28))),
              if (photo.isNotEmpty)
                Positioned(
                  left: 24,
                  right: 24,
                  top: 24,
                  bottom: 24,
                  child: SvgPicture.asset(
                    AppConstants.icons.penSquare,
                    package: AppConstants.packageImage,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
