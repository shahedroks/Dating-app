import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/ui/components/avatar/circle_avatar_with_border.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/user_image_card/image_carousel.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/navigation_utils.dart';

class SwiperCard extends StatefulWidget {
  final UserDataModel currentCandidate;
  final ValueNotifier<int> imageNotifier;
  final void Function(int) onCandidateUpdated;
  final bool showLikeOverlay;
  final bool showDislikeOverlay;
  final bool isCurrentCard;

  const SwiperCard({
    super.key,
    required this.currentCandidate,
    required this.imageNotifier,
    required this.onCandidateUpdated,
    this.showLikeOverlay = false,
    this.showDislikeOverlay = false,
    this.isCurrentCard = false,
  });

  @override
  State<SwiperCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwiperCard> {
  late UserDataModel currentCandidate;

  @override
  void initState() {
    super.initState();
    currentCandidate = widget.currentCandidate;
  }

  @override
  Widget build(BuildContext context) {
    void handleSignal(index) {
      widget.onCandidateUpdated(index);
    }

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(
        color: kCardPrimaryColor,
        borderRadius: BorderRadius.all(Radius.circular(38)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                  child: Stack(
                    children: [
                      Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(35)),
                        ),
                        child: ImageCarousel(
                          imagePaths: widget.currentCandidate.imageAssetPaths,
                          pageNotifier: widget.imageNotifier,
                          height: 1084,
                          width: 719,
                        ),
                      ),
                      // Page indicator
                      Positioned(
                        top: 16,
                        left: 20,
                        right: 20,
                        bottom: 16,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.currentCandidate.imageAssetPaths.length >
                                1)
                              ValueListenableBuilder<int>(
                                valueListenable: widget.imageNotifier,
                                builder: (context, currentPage, _) {
                                  return AnimatedSmoothIndicator(
                                    activeIndex: currentPage,
                                    count: widget.currentCandidate
                                        .imageAssetPaths.length,
                                    effect: const ExpandingDotsEffect(
                                      activeDotColor: Colors.white,
                                      dotHeight: 8,
                                      dotWidth: 8,
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 8, bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        /// The name and the age and up arrow preview
                        //
                        Text(
                          widget.currentCandidate.age == '0'
                              ? widget.currentCandidate.name
                              : '${widget.currentCandidate.name}, ${widget.currentCandidate.age}',
                          style: const TextStyle(
                            color: kWhiteColor,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 26,
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            final index = await navigateToUserView(
                                context, widget.currentCandidate);

                            if (index != null) {
                              handleSignal(index);
                            }
                          },
                          child: const CircleAvatarWithBorder(
                            radius: 15.0,
                            borderColor: kWhiteColor,
                            backgroundColor: Colors.transparent,
                            borderWidth: 1,
                            widget: Icon(
                              Icons.keyboard_arrow_up_rounded,
                              color: kWhiteColor,
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    /// The location and the distance
                    //
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/svgs/location_heart.svg',
                          color: kPrimaryColor,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          '${widget.currentCandidate.city}, ${widget.currentCandidate.distance} away',
                          style: const TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Overlay for "Like" and "Dislike"
          if (widget.isCurrentCard && widget.showLikeOverlay)
            Positioned(
              top: 100,
              right: 100,
              child: _buildOverlay("Like"),
            ),
          if (widget.isCurrentCard && widget.showDislikeOverlay)
            Positioned(
              top: 100,
              left: 100,
              child: _buildOverlay("Dislike"),
            ),
        ],
      ),
    );
  }

  Widget _buildOverlay(String type) {
    String gifPath;

    if (type == "Like") {
      gifPath = 'assets/gifs/yep.gif';
    } else {
      gifPath = 'assets/gifs/nah.gif';
    }
    return Image.asset(
      gifPath,
      width: 250,
      height: 250,
    );
  }
}
