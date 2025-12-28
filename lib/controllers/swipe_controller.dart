import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class SwipeController {
  final BuildContext context;
  bool _isPopupShowing = false;
  final List<String> _popupQueue = [];
  final CardSwiperDirection direction;

  SwipeController(
      {required this.context, this.direction = CardSwiperDirection.none});

  // Handle the swipe logic
  Future<void> performSwipe({
    required int previousIndex,
    required int currentIndex,
    required List<UserDataModel> candidates,
    required Map<int, ValueNotifier<int>> imageNotifiers,
    required CardSwiperDirection direction,
    required Function onImageIndexNotifier,
    required Function onLastCardSwipe,
    required Function onSwipeResult,
  }) async {
    final bool isWithinBounds = currentIndex < candidates.length;
    final userId = candidates[previousIndex].id;
    final swipeDirection = _mapDirection(direction);

    final swipeData = {
      'userId': userId.toString(),
      'swipe': swipeDirection,
    };

    debugPrintCustom('Swipe data: $swipeData');

    if (isWithinBounds) {
      onImageIndexNotifier(currentIndex);
      imageNotifiers[currentIndex]?.value = 0;
      await _performSwipeApiCall(swipeData);
      onSwipeResult(currentIndex);
    } else {
      await _handleLastCardSwipe(currentIndex, swipeData, onLastCardSwipe);
    }
  }

  Future<void> swipe({
    required int userId,
    required String direction,
  }) async {
    final swipeData = {
      'userId': userId.toString(),
      'swipe': direction.toUpperCase(),
    };

    debugPrintCustom('Swipe data, $swipeData');

    await _performSwipeApiCall(swipeData);

    if (!context.mounted) return;
    Navigator.pop(context);
  }

  // Perform the API call to handle swipe
  Future<bool> _performSwipeApiCall(Map<String, String> swipeData) async {
    try {
      final response = await ApiService.swipeUser(context, swipeData);
      // Checking if both were successfully retrieved and are not null
      final bool isMatch = checkForMatch(response);
      if (isMatch) {
        _enqueuePopup('You have a new match!');
      }
      debugPrintCustom('Swipe response: $response');
      return true;
    } catch (e) {
      debugPrintCustom('Error occurred while swiping: $e');
      return false;
    }
  }

  // Handle the last card swipe scenario
  Future<bool> _handleLastCardSwipe(int currentIndex,
      Map<String, String> swipeData, Function onLastCardSwipe) async {
    try {
      final response = await ApiService.swipeUser(context, swipeData);
      // Checking if both were successfully retrieved and are not null
      final bool isMatch = checkForMatch(response);
      if (isMatch) {
        _enqueuePopup('You have a new match!');
      }
      debugPrintCustom('Last card swipe response: $response');
    } catch (e) {
      debugPrintCustom('Error occurred while swiping the last card: $e');
    }

    onLastCardSwipe(currentIndex);
    return false;
  }

  void _enqueuePopup(String message) {
    if (_isPopupShowing) {
      _popupQueue.add(message);
    } else {
      _showMatchPopup(message);
    }
  }

  void _showMatchPopup(String message) {
    _isPopupShowing = true;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Matched!'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _isPopupShowing = false;
                _popupQueue.removeAt(0);
                if (_popupQueue.isNotEmpty) {
                  _showMatchPopup(_popupQueue.first);
                }
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  String _mapDirection(CardSwiperDirection direction) {
    switch (direction) {
      case CardSwiperDirection.right:
        return 'RIGHT';
      case CardSwiperDirection.left:
        return 'LEFT';
      case CardSwiperDirection.top:
        return 'UP';
      default:
        return '';
    }
  }

  bool checkForMatch(Map<String, dynamic> response) {
    // Safely extracting swipe data with null check
    final wasSwiped =
        response['data']['was_swiped']?['swipe']?.toString().toUpperCase();
    final swipe = response['data']['swipe']?['swipe']?.toString().toUpperCase();

    // Checking if both were successfully retrieved and are not null
    return wasSwiped != null && swipe != null && wasSwiped == swipe;
  }
}
