import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/swipe_match_controller.dart';
import 'package:tutoke_app/enums/swipe_direction_enum.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class SwipeDataProvider with ChangeNotifier {
  List<UserDataModel> _candidates = [];
  Map<int, ValueNotifier<int>> _imageNotifiers = {};
  int _currentIndex = 0;
  List<UserDataModel> get candidates => _candidates;
  int get currentIndex => _currentIndex;

  void setCandidates(List<UserDataModel> newCandidates) {
    _candidates = newCandidates;
    _currentIndex = 0;
    notifyListeners();
  }

  void cardSwipe(BuildContext context, CardSwiperDirection direction) {
    final swipeMatchController =
        Provider.of<SwipeMatchController>(context, listen: false);

    if (_currentIndex >= 0 && _currentIndex < _candidates.length) {
      swipeMatchController.performSwipeApiCall({
        'userId': _candidates[_currentIndex].id.toString(),
        'swipe': _mapDirection(direction),
      });

      // move to the next candidate if there is one
      if (_currentIndex < _candidates.length - 1) {
        _currentIndex++;
      } else {
        _candidates.clear();
      }

      debugPrintCustom('Global card current index updated to: $_currentIndex');
      notifyListeners();
    }
  }

  void detailViewSwipe(
      BuildContext context, int userId, CardSwiperDirection direction) {
    final swipeMatchController =
        Provider.of<SwipeMatchController>(context, listen: false);
    int index = _candidates.indexWhere((candidate) => candidate.id == userId);

    swipeMatchController.performSwipeApiCall({
      'userId': userId.toString(),
      'swipe': _mapDirection(direction),
    });

    // move to the next candidate if there is one
    if (index >= 0 && index < _candidates.length) {
      if (_currentIndex < _candidates.length - 1) {
        _currentIndex++;
      } else {
        _candidates.clear();
      }

      debugPrintCustom(
          'Global detail current index updated to: $_currentIndex');
      notifyListeners();
    }
  }

  // Method to return a ValueNotifier for each candidate's image carousel
  ValueNotifier<int> getImageNotifier(int index) {
    if (!_imageNotifiers.containsKey(index)) {
      _imageNotifiers[index] = ValueNotifier<int>(0);
    }
    return _imageNotifiers[index]!;
  }

  String _mapDirection(CardSwiperDirection direction) {
    switch (direction) {
      case CardSwiperDirection.right:
        return SwipeDirection.right.name.toUpperCase();
      case CardSwiperDirection.left:
        return SwipeDirection.left.name.toUpperCase();
      case CardSwiperDirection.top:
        return SwipeDirection.up.name.toUpperCase();
      default:
        return '';
    }
  }
}
