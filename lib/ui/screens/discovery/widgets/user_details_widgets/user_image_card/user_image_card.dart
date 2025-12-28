import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tutoke_app/ui/components/avatar/svg_circle_avatar_with_shadow.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/user_image_card/image_carousel.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class UserImageCard extends StatefulWidget {
  final List<String> imageAssetPaths;
  final String city;
  final String distance;
  final String name;
  final String age;
  final String? actionSvgAsset;
  final bool isCurrentUser;
  final bool isMatched;
  final VoidCallback? onBackTap;
  final VoidCallback? onActionTap;
  final VoidCallback? onLikeTap;
  final VoidCallback? onDislikeTap;
  final VoidCallback? onChatTap; // Callback (if matched)

  const UserImageCard({
    super.key,
    required this.imageAssetPaths,
    required this.city,
    required this.distance,
    required this.name,
    required this.age,
    this.actionSvgAsset,
    this.isCurrentUser = false,
    this.isMatched = false,
    this.onBackTap,
    this.onActionTap,
    this.onLikeTap,
    this.onDislikeTap,
    this.onChatTap,
  });

  @override
  State<UserImageCard> createState() => _UserImageCardState();
}

class _UserImageCardState extends State<UserImageCard> {
  final ValueNotifier<int> _currentPageNotifier = ValueNotifier<int>(0);

  @override
  void dispose() {
    _currentPageNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 600.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        // image: DecorationImage(
        //   fit: BoxFit.cover,
        //   alignment: Alignment.topCenter,
        //   image: AssetImage(imageAssetPath),
        // ),
      ),
      child: Stack(
        children: [
          // Container(
          //   decoration: const BoxDecoration(
          //     borderRadius: BorderRadius.all(Radius.circular(30.0)),
          //     gradient: LinearGradient(
          //       begin: Alignment.center,
          //       end: Alignment.bottomCenter,
          //       colors: [Colors.transparent, kSecondaryColor],
          //     ),
          //   ),
          // ),
          ClipRRect(
            borderRadius: BorderRadius.circular(30.0),
            child: ImageCarousel(
              imagePaths: widget.imageAssetPaths,
              pageNotifier: _currentPageNotifier,
            ),
          ),
          Positioned(
            top: 16,
            left: 20,
            right: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side back arrow button
                SvgCircleAvatarWithShadow(
                  radius: 18.0,
                  backgroundColor: Colors.white.withOpacity(0.75),
                  svgAsset: 'assets/svgs/arrow-left.svg',
                  onTap: widget.onBackTap,
                ),

                // Middle scroll position button
                if (widget.imageAssetPaths.length > 1)
                  ValueListenableBuilder<int>(
                    valueListenable: _currentPageNotifier,
                    builder: (context, currentPage, _) {
                      return AnimatedSmoothIndicator(
                        activeIndex: currentPage,
                        count: widget.imageAssetPaths.length,
                        effect: const ExpandingDotsEffect(
                          activeDotColor: Colors.white,
                          dotHeight: 8,
                          dotWidth: 8,
                        ),
                      );
                    },
                  ),

                // Right side triple dot buttons
                SvgCircleAvatarWithShadow(
                  radius: 18.0,
                  backgroundColor: Colors.black.withOpacity(0.20),
                  svgAsset: widget.actionSvgAsset ?? 'assets/svgs/dot-dot.svg',
                  onTap: widget.onActionTap,
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 28,
            left: 20,
            right: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Conditionally display city or distance
                    Text(
                      widget.city.isNotEmpty
                          ? (widget.distance.isNotEmpty
                              ? '${widget.city}, ${widget.distance} away'
                              : widget.city)
                          : (widget.distance.isNotEmpty
                              ? '${widget.distance} away'
                              : ''), // Fallback if neither is available
                      style: const TextStyle(
                        color: kWhiteColor,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      widget.name,
                      style: const TextStyle(
                        color: kWhiteColor,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 35,
                      ),
                    ),
                    if (widget.age != '0') const Gap(4),
                    if (widget.age != '0')
                      Text(
                        widget.age != '0' ? widget.age : '',
                        style: const TextStyle(
                          color: kWhiteColor,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 28,
                        ),
                      ),
                  ],
                ),

                // Buttons on the right: like, dislike, and chat
                // This code checks if isCurrentUser is false (indicating that the current user is not viewing their own profile).
                // If it's false, it displays the column with the SvgCircleAvatarWithShadow widgets.
                // If isCurrentUser is true, the column will not be displayed.
                if (!widget.isCurrentUser)
                  Column(
                    children: [
                      if (!widget.isMatched)
                        SvgCircleAvatarWithShadow(
                          radius: 28.0,
                          backgroundColor: Colors.white.withOpacity(0.35),
                          svgAsset: 'assets/svgs/love.svg',
                          onTap: widget.onLikeTap ??
                              () => debugPrintCustom('Like was tapped'),
                        ),
                      const Gap(20),
                      if (!widget.isMatched)
                        SvgCircleAvatarWithShadow(
                          radius: 28.0,
                          backgroundColor: Colors.white.withOpacity(0.35),
                          svgAsset: 'assets/svgs/x.svg',
                          onTap: widget.onDislikeTap ??
                              () => debugPrintCustom('Dislike was tapped'),
                        ),
                      const Gap(20),
                      // if (widget.isMatched)
                      //   SvgCircleAvatarWithShadow(
                      //     radius: 28.0,
                      //     backgroundColor: Colors.white.withOpacity(0.35),
                      //     svgAsset: 'assets/svgs/inbox.svg',
                      //     onTap: widget.onChatTap ??
                      //         () => debugPrintCustom('Chat was tapped'),
                      //   ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
