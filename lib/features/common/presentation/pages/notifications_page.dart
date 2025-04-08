import 'dart:io';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/notification_bloc/notification_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/app_bar_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/empty_state_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/notification_item.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/notifications_loader_view.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/paginator.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:vibration/vibration.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  late NotificationBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = context.read<NotificationBloc>()..add(GetNotifications());
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: BlocProvider(
        create: (context) => context.read<LanguageBloc>(),
        child: Scaffold(
          backgroundColor: context.appBarTheme.backgroundColor,
          appBar: AppBarWrapper(
            hasBackButton: true,
            title: context.localize(NavigatorLocaleKeys.notifications),
            actions: [
              BlocBuilder<ProfileBloc, ProfileState>(builder: (ctx, state) {
                if (state.user.notificationCount > 0) {
                  return GestureDetector(
                    onTap: () {
                      showCustomAdaptiveDialog(
                        context,
                        title: context.readLocalize(NavigatorLocaleKeys.mark_everything_as_read),
                        description: context.readLocalize(NavigatorLocaleKeys.mark_everything_as_read_description),
                        cancelText: context.readLocalize(NavigatorLocaleKeys.cancel),
                        confirmText: context.readLocalize(NavigatorLocaleKeys.mark),
                        onConfirm: () {
                          context.read<ProfileBloc>().add(UpdateProfileLocally(notificationCount: 0));
                          bloc.add(const ReadAllNotifications());
                        },
                      );
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: SvgPicture.asset(AppIcons.checks),
                    ),
                  );
                }
                return const SizedBox.shrink();
              })
            ],
          ),
          body: RefreshIndicator.adaptive(
            backgroundColor: context.colorScheme.primaryContainer,
            onRefresh: () async {
              if (Platform.isAndroid && (await Vibration.hasVibrator() ?? false)) {
                Vibration.vibrate(amplitude: 32, duration: 40);
              } else if (Platform.isIOS) {
                HapticFeedback.lightImpact();
              }
              bloc.add(GetNotifications());
            },
            child: BlocBuilder<NotificationBloc, NotificationState>(builder: (ctx, state) {
              if (state.getNotificationsStatus.isInProgress) {
                return const NotificationsLoaderView();
              } else if (state.getNotificationsStatus.isSuccess) {
                if (state.notifications.isEmpty) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: SizedBox(
                      height: context.sizeOf.height - context.padding.bottom - kToolbarHeight - context.padding.top,
                      child: Center(
                        child: EmptyStateWidget(
                          icon: AppImages.notificationsEmpty,
                          title: context.localize(NavigatorLocaleKeys.there_is_no_notifications_yet),
                          subtitle: context.localize(NavigatorLocaleKeys.notifications_empty_subtitle),
                        ),
                      ),
                    ),
                  );
                }
                return Paginator(
                  fetchMoreFunction: () {
                    context.read<NotificationBloc>().add(GetMoreNotifications());
                  },
                  paginatorStatus: state.getNotificationsStatus,
                  hasMoreToFetch: state.fetchMore,
                  physics: const AlwaysScrollableScrollPhysics(),
                  separatorBuilder: (context, index) {
                    if (state.notifications.length == (index + 1)) {
                      return const SizedBox.shrink();
                    }
                    return Divider(height: 1, color: context.theme.dividerColor, indent: 34);
                  },
                  itemCount: state.notifications.length,
                  itemBuilder: (context, index) {
                    return NotificationItem(notification: state.notifications[index]);
                  },
                );
              } else if (state.getNotificationsStatus.isFailure) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(context.localize(NavigatorLocaleKeys.failure_in_loading)),
                  ),
                );
              }
              return const SizedBox();
            }),
          ),
        ),
      ),
    );
  }
}
