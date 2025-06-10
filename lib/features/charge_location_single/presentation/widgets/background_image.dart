import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/logo_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BackgroundImage extends StatelessWidget {
  final ValueNotifier<double> headerOpacity;
  final String logo;

  const BackgroundImage({
    super.key,
    required this.logo,
    required this.headerOpacity,
  });

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQueryData.fromView(View.of(context));
    final height = context.sizeOf.height;
    return Positioned(
      top: 0,
      right: 0,
      left: 0,
      bottom: 0,
      child: ValueListenableBuilder(
        valueListenable: headerOpacity,
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      width: double.infinity,
                      height: context.sizeOf.height * 0.3,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            AppConstants.images.locationSingleHeaderBg,
                            package: AppConstants.packageImage,
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const Spacer()
                  ],
                ),
                Positioned(
                  left: 16,
                  bottom: (height - viewInsets.padding.top) * 0.82,
                  child: LogoContainer(
                    logo: logo,
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
