import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/swipe_data_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/screens/onboarding/find.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_home_widgets/swiper/swiper_card.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class SwiperMain extends StatefulWidget {
  const SwiperMain({super.key});

  @override
  State<SwiperMain> createState() => _SwiperPageState();
}

class _SwiperPageState extends State<SwiperMain> {
  final CardSwiperController cardSwiperController = CardSwiperController();
  bool showYepOverlay = false;
  bool showNahOverlay = false;

  @override
  void initState() {
    super.initState();
    _loadFeeds();
  }

  Future<void> _loadFeeds() async {
    try {
      final fetchedCandidates = await ApiService.fetchFeeds(context);
      if (!mounted) return;
      context.read<SwipeDataProvider>().setCandidates(fetchedCandidates);
    } catch (e) {
      debugPrintCustom('Error loading feeds: $e');
    }
  }

  @override
  void dispose() {
    cardSwiperController.dispose();
    super.dispose();
  }

  FutureOr<bool> _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) async {
    final swipeData = context.read<SwipeDataProvider>();
    swipeData.cardSwipe(context, direction);
    return true;
  }

  void _onSwipeDirectionChange(CardSwiperDirection currentDirection, _) {
    if (currentDirection == CardSwiperDirection.right) {
      setState(() {
        showYepOverlay = true;
        showNahOverlay = false;
      });
    } else if (currentDirection == CardSwiperDirection.left) {
      setState(() {
        showYepOverlay = false;
        showNahOverlay = true;
      });
    } else {
      setState(() {
        showYepOverlay = false;
        showNahOverlay = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final swipeData = context.watch<SwipeDataProvider>();
    final candidates = swipeData.candidates;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Flexible(
              child: candidates.isEmpty
                  ? const Find()
                  : CardSwiper(
                      isLoop: false,
                      controller: cardSwiperController,
                      cardsCount: candidates.length,
                      initialIndex: swipeData.currentIndex,
                      onSwipe: _onSwipe,
                      padding: EdgeInsets.zero,
                      numberOfCardsDisplayed: 1,
                      allowedSwipeDirection: const AllowedSwipeDirection.only(
                          right: true, left: true, up: false),
                      onSwipeDirectionChange: _onSwipeDirectionChange,
                      cardBuilder: (context, index, _, __) {
                        if (index < 0 || index >= swipeData.candidates.length) {
                          return null;
                        }

                        bool isCurrentCard = index == swipeData.currentIndex;

                        return SwiperCard(
                          key: ValueKey(index),
                          currentCandidate: candidates[index],
                          imageNotifier: swipeData.getImageNotifier(index),
                          showLikeOverlay: showYepOverlay,
                          showDislikeOverlay: showNahOverlay,
                          isCurrentCard: isCurrentCard,
                          onCandidateUpdated: (index) {
                            cardSwiperController.moveTo(index);
                          },
                        );
                      },
                    ),
            ),
            // Swipe action buttons
            if (candidates.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      height: 53,
                      width: 53,
                      child: FloatingActionButton(
                        heroTag: 'dislike_button',
                        elevation: 0.0,
                        backgroundColor: kWhiteColor,
                        splashColor: Colors.red.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(100), // Fully rounded
                          side: BorderSide(
                            color: kPrimaryBlackColor
                                .withOpacity(0.1), // Border color
                            width: 1.5, // Border width
                          ),
                        ),
                        onPressed: () => cardSwiperController.swipe(
                            CardSwiperDirection
                                .left), // Trigger swipe left action
                        child: SvgPicture.asset(
                          'assets/svgs/dislike.svg',
                          semanticsLabel: 'Dislike Button Icon',
                          // color: kPremiumPricingColor,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 53,
                      width: 53,
                      child: FloatingActionButton(
                        heroTag: 'like_button',
                        elevation: 0.0,
                        backgroundColor: kWhiteColor,
                        splashColor: Colors.red.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(100), // Fully rounded
                          side: BorderSide(
                            color: kPrimaryBlackColor
                                .withOpacity(0.1), // Border color
                            width: 1.5, // Border width
                          ),
                        ),
                        onPressed: () {
                          cardSwiperController.swipe(CardSwiperDirection
                              .right); // Trigger swipe right action
                        },
                        child: SvgPicture.asset(
                          'assets/svgs/forward.svg',
                          semanticsLabel: 'Like Button Icon',
                          // color: kPrimaryColor,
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
