import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/subscription_level_enum.dart';
import 'package:tutoke_app/models/subscription_features_model.dart';
import 'package:tutoke_app/util/constants/subscription_features.dart';

class SubscriptionProvider with ChangeNotifier {
  SubscriptionFeatures _currentFeatures = freeFeatures;
  SubscriptionLevel _currentLevel = SubscriptionLevel.free;

  ThemeData get currentTheme => _currentFeatures.theme;
  SubscriptionFeatures get currentFeatures => _currentFeatures;
  SubscriptionLevel get currentLevel => _currentLevel;

  void updateSubscription(SubscriptionLevel level) {
    _currentLevel = level;
    switch (level) {
      case SubscriptionLevel.ghost:
        _currentFeatures = ghostFeatures;
        break;
      case SubscriptionLevel.premium:
        _currentFeatures = premiumFeatures;
        break;
      case SubscriptionLevel.singlePurchase:
        _currentFeatures = singlePurchaseFeatures;
        break;
      case SubscriptionLevel.free:
      default:
        _currentFeatures = freeFeatures;
    }
    notifyListeners();
  }
}
