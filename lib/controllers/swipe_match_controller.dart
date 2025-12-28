import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/swipe_data_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_home_widgets/its_a_match.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class SwipeMatchController extends ChangeNotifier {
  final BuildContext context;
  final Queue<UserDataModel> _overlayQueue = Queue<UserDataModel>();
  ItsAMatchOverlay? _currentOverlay;

  SwipeMatchController({
    required this.context,
  });

  Future<void> performSwipeApiCall(Map<String, String> swipeData) async {
    try {
      debugPrintCustom('Performed swipe with data $swipeData');
      final response = await ApiService.swipeUser(context, swipeData);
      debugPrintCustom('previous card swipe response: $response');

      final bool isMatch = checkForMatch(response);

      if (isMatch && swipeData.containsKey('userId')) {
        final userId = int.parse(swipeData['userId']!);
        final userData = Provider.of<SwipeDataProvider>(context, listen: false)
            .candidates
            .firstWhere((candidate) => candidate.id == userId);

        Future.delayed(
            const Duration(seconds: 1), () => _queueOverlayMessage(userData));
      } else {
        debugPrintCustom('User ID missing in swipeData or no match found');
      }
    } catch (e) {
      debugPrintCustom('Error occurred while swiping: $e');
    }
  }

  void _queueOverlayMessage(UserDataModel userData) {
    _overlayQueue.add(userData);
    if (_currentOverlay == null) {
      _showNextOverlay();
    }
  }

  void _showNextOverlay() {
    if (_overlayQueue.isNotEmpty && _currentOverlay == null) {
      final userData = _overlayQueue.removeFirst();
      debugPrintCustom('Show overlay displaying for message: ${userData.name}');

      _currentOverlay = ItsAMatchOverlay(context, onDismissed: () {
        _currentOverlay = null;
        _showNextOverlay();
      });

      _currentOverlay?.show(userData);
      notifyListeners();
    }
  }

  bool checkForMatch(Map<String, dynamic> response) {
    final wasSwiped =
        response['data']['was_swiped']?['swipe']?.toString().toUpperCase();
    final swipe = response['data']['swipe']?['swipe']?.toString().toUpperCase();
    debugPrintCustom('wasSwiped: $wasSwiped, swipe: $swipe');
    return wasSwiped != null && swipe != null && wasSwiped == swipe;
    // return true;
  }
}
