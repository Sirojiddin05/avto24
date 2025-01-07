import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/notification_bloc/notification_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/pages/notifications_page.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/app_bar_wrapper.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/auhed_user_profile_body.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/un_authed_user_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ScrollController controller;

  @override
  void initState() {
    super.initState();
    controller = ScrollController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBarWrapper(
      //   child: Row(
      //     children: [
      //       const SizedBox(width: 16),
      //       Hero(
      //         tag: 'mainLogo',
      //         child: SvgPicture.asset(AppIcons.splashLogo, width: 80, height: 20),
      //       ),
      //       const Spacer(),
      //       BlocBuilder<AuthenticationBloc, AuthenticationState>(
      //         builder: (ctx, state) {
      //           if (state.authenticationStatus.isAuthenticated) {
      //             return GestureDetector(
      //               onTap: () => Navigator.of(context, rootNavigator: true).push(
      //                 MaterialWithModalsPageRoute(
      //                   builder: (ctx) => MultiBlocProvider(
      //                     providers: [
      //                       BlocProvider.value(value: context.read<NotificationBloc>()),
      //                       BlocProvider.value(value: context.read<ProfileBloc>()),
      //                     ],
      //                     child: Theme(data: context.theme, child: const NotificationsPage()),
      //                   ),
      //                 ),
      //               ),
      //               behavior: HitTestBehavior.opaque,
      //               child: Padding(
      //                 padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      //                 child: BlocBuilder<ProfileBloc, ProfileState>(
      //                   buildWhen: (o, n) => o.user.notificationCount != n.user.notificationCount,
      //                   builder: (ctx, state) {
      //                     final user = state.user;
      //                     final unreadNotificationCount = user.notificationCount;
      //                     return Badge(
      //                       isLabelVisible: unreadNotificationCount != 0,
      //                       smallSize: 10,
      //                       alignment: const Alignment(0.8, -0.8),
      //                       child: SvgPicture.asset(
      //                         AppIcons.notificationsBlue,
      //                         height: 26,
      //                         width: 26,
      //                         colorFilter: const ColorFilter.mode(
      //                           AppColors.grey,
      //                           BlendMode.srcIn,
      //                         ),
      //                       ),
      //                     );
      //                   },
      //                 ),
      //               ),
      //             );
      //           }
      //           return const SizedBox();
      //         },
      //       ),
      //     ],
      //   ),
      // ),
      body: BlocBuilder<AuthenticationBloc, AuthenticationState>(
        buildWhen: (o, n) => o.authenticationStatus != n.authenticationStatus,
        builder: (context, state) {
          if (state.authenticationStatus.isAuthenticated) {
            return AuthedUserProfileBody(controller: controller);
          }
          return UnAuthedUserProfileBody(controller: controller);
        },
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
