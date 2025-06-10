import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/streams/like_stream.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/no_auth_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/review_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/review_bloc/review_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/like_animation.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';

class ReviewShareAndLike extends StatefulWidget {
  const ReviewShareAndLike({super.key, required this.context, required this.review});

  final BuildContext context;
  final ReviewEntity review;

  @override
  State<ReviewShareAndLike> createState() => _ReviewShareAndLikeState();
}

class _ReviewShareAndLikeState extends State<ReviewShareAndLike> {
  late bool liked;

  late int likeCount;

  @override
  void initState() {
    super.initState();
    liked = widget.review.isLiked;
    likeCount = widget.review.likesCount;
  }

  // @override
  // void didUpdateWidget(covariant ReviewShareAndLike oldWidget) {
  //   print('liked XXXX: $liked');
  //
  //   liked = widget.review.isLiked;
  //
  //   likeCount = widget.review.likesCount;
  //
  //   super.didUpdateWidget(oldWidget);
  // }

  /// --- Methods ---

  // Function to handle sharing the review.
  onShare() async {
    await Share.share(widget.review.shortUrl);
  }

  void generallyLocalChangeReviewLike(bool isLiked) {
    navigatorServiceLocator<LikeStream>().sink.add({"review_id": widget.review.id, "is_liked": isLiked});
    // context
    //     .read<ProfileBloc>()
    //     .add(ChangeProfileDetailEvent(change: {'reaction': isLiked}));
  }

  void onLikeTapped() {
    if (context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated) {
      setState(() {
        liked = !liked;
        likeCount += liked ? 1 : (-1);
      });

      generallyLocalChangeReviewLike(liked);

      context.read<ReviewBloc>().add(OnLikeReactionEvent(
          onSuccess: () {},
          isLiked: liked,
          id: widget.review.id,
          onError: (bool isLiked) => generallyLocalChangeReviewLike(!isLiked)));
    } else {
      showModalBottomSheet(
        context: context,
        builder: (ctx) => BlocProvider(
          create: (context) => context.read<LanguageBloc>(),
          child: NoAuthSheet(
            ctx,
            onConfirm: () {
              context.read<AuthenticationBloc>().add(CallLoginEvent());
              // Navigator.of(context).push(MaterialPageRoute(builder: (_) => SignInPage()));
            },
          ),
        ),
      );
    }
  }

  /// --- Widgets ---
  Widget get shareButton => WScaleAnimation(
        onTap: onShare,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 72, 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppConstants.icons.share,
                package: AppConstants.packageImage,
              ),
              const SizedBox(width: 4),
              Text(context.localize(NavigatorLocaleKeys.share),
                  style: context.textTheme.labelMedium!.copyWith(color: AppColors.shuttleGrey))
            ],
          ),
        ),
      );

  Widget get likeCountWidget => likeCount > 0
      ? Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Row(
            children: [
              SvgPicture.asset(
                AppConstants.icons.likedUserBlue,
                package: AppConstants.packageImage,
              ),
              const SizedBox(width: 8),
              Text("$likeCount ${context.localize(NavigatorLocaleKeys.people_liked)}",
                  style: context.textTheme.labelMedium!
                      .copyWith(color: liked ? AppColors.dodgerBlue1 : AppColors.secondaryText)),
            ],
          ),
        )
      : Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Row(
            children: [
              SvgPicture.asset(
                AppConstants.icons.likedUserGrey,
                package: AppConstants.packageImage,
              ),
              const SizedBox(width: 8),
              Text('',
                  // context.watch<LocaleBloc>().state.localeEntity.noRatedYet,
                  style: context.textTheme.labelMedium!
                      .copyWith(color: liked ? AppColors.dodgerBlue1 : AppColors.secondaryText)),
            ],
          ),
        );

  //const SizedBox();

  Widget get likeIconButton {
    return RepaintBoundary(
      child: LikeAnimation(
        onTap: onLikeTapped,
        usefulText: context.localize(NavigatorLocaleKeys.useful),
        isLiked: liked,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 12, 12),
          child: SvgPicture.asset(
            liked ? AppConstants.icons.likedActive : AppConstants.icons.likedInactive,
            package: AppConstants.packageImage,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext c) {
    return Row(
      children: [
        likeCountWidget,
        const Spacer(),
        likeIconButton,
      ],
    );
  }
}
