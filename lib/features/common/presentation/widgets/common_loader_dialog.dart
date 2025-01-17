import 'dart:math';

import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';

showCommonLoaderDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return BlocProvider.value(
        value: context.read<AuthenticationBloc>(),
        child: BlocListener<AuthenticationBloc, AuthenticationState>(
          listenWhen: (o, n) => o.hasLoading != n.hasLoading,
          listener: (context, state) async {
            if (!state.hasLoading) {
              Navigator.of(context).pop();
            }
          },
          child: const PopScope(
            canPop: false,
            child: Center(child: AnimatedLoaderIndicator()),
          ),
        ),
      );
    },
  );
}

class AnimatedLoaderIndicator extends StatefulWidget {
  const AnimatedLoaderIndicator({super.key});

  @override
  State<AnimatedLoaderIndicator> createState() => _AnimatedLoaderIndicatorState();
}

class _AnimatedLoaderIndicatorState extends State<AnimatedLoaderIndicator> with TickerProviderStateMixin {
  late AnimationController _iconAnimationController;

  @override
  void initState() {
    super.initState();
    _iconAnimationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))..repeat();
  }

  @override
  void dispose() {
    _iconAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      width: 32,
      child: AnimatedBuilder(
        animation: _iconAnimationController,
        builder: (context, child) {
          return Transform.rotate(
            angle: _iconAnimationController.value * pi,
            child: child,
          );
        },
        child: SvgPicture.asset(
          AppIcons.loaderIndicator,
          color: Colors.white,
        ),
      ),
    );
  }
}
