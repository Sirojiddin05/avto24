import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/config/app_images.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/logo_container.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';

class FuelBackgroundImage extends StatefulWidget {
  final ValueNotifier<double> headerOpacity;
  final String logo;
  final MapStationDetailEntity fuelDetail;

  const FuelBackgroundImage({
    super.key,
    required this.logo,
    required this.headerOpacity,
    required this.fuelDetail,
  });

  @override
  State<FuelBackgroundImage> createState() => _FuelBackgroundImageState();
}

class _FuelBackgroundImageState extends State<FuelBackgroundImage> {
  int currentIndex = 0;

  Widget get indicator => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.fuelDetail.galleries.asMap().entries.map((entry) {
          int index = entry.key;
          return Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 2.0,
                margin: const EdgeInsets.symmetric(horizontal: 6.0),
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? Colors.white
                      : Colors.white.withOpacity(0.20),
                ),
              ),
            ),
          );
        }).toList(),
      );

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
        valueListenable: widget.headerOpacity,
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: Stack(
              children: [
                widget.fuelDetail.galleries.isEmpty
                    ? Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: context.sizeOf.height * 0.3,
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                          colors: [
                            Color(0xff12314A),
                            Color(0xff061018),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        )),
                        child: SvgPicture.asset(AppIcons.emptyAvtoIcon,
                            height: 80, width: 80))
                    : Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          CarouselSlider.builder(
                            itemCount: widget.fuelDetail.galleries.length,
                            itemBuilder: (context, index, realIndex) {
                              if (index < widget.fuelDetail.galleries.length) {
                                return Container(
                                  width: double.infinity,
                                  height: context.sizeOf.height * 0.3,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: CachedNetworkImageProvider(
                                        widget.fuelDetail.galleries[index],
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                              } else {
                                return Container();
                              }
                            },
                            options: CarouselOptions(
                              viewportFraction: 1,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  currentIndex = index;
                                });
                              },
                            ),
                          ),
                          const Spacer()
                        ],
                      ),
                Positioned(
                  left: 16,
                  bottom: (height - viewInsets.padding.top) * 0.84,
                  child: LogoContainer(
                    logo: widget.logo,
                  ),
                ),
                if (widget.fuelDetail.galleries.isNotEmpty)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: (height - viewInsets.padding.top) * 0.82),
                      child: indicator,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
