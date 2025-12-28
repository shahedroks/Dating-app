import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/subscription_level_enum.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class SubscriptionChoicesModel extends ChangeNotifier {
  static SubscriptionLevel soloPackage = SubscriptionLevel.singlePurchase;
  static SubscriptionLevel premiumPackage = SubscriptionLevel.premium;
  static SubscriptionLevel ghostPackage = SubscriptionLevel.ghost;

  String _selectedDuration = '14 days';
  SubscriptionLevel? _selectedCategory = soloPackage;
  Map<String, bool> _selectedSingleItems = {};

  // Prices for packages and single items
  final Map<String, double> singleItemPrices = {
    'Filters': 30000,
    '500+ swipes': 40000,
    'See who likes you': 30000,
  };
  final double _premiumPrice = 50000;
  final double _ghostPrice = 70000;

  // Getters
  String get selectedDuration => _selectedDuration;
  SubscriptionLevel? get selectedPackage => _selectedCategory;
  Map<String, bool> get selectedSingleItems => _selectedSingleItems;
  bool get isSoloSelected => _selectedCategory == soloPackage;
  bool get isPremiumSelected => _selectedCategory == premiumPackage;
  bool get isGhostSelected => _selectedCategory == ghostPackage;
  double get price {
    double totalPrice;

    switch (_selectedCategory) {
      case SubscriptionLevel.singlePurchase:
        totalPrice = _calculateSinglePackagePrice();
        break;
      case SubscriptionLevel.premium:
        totalPrice = _premiumPrice;
        break;
      case SubscriptionLevel.ghost:
        totalPrice = _ghostPrice;
        break;
      default:
        totalPrice = 0;
    }

    if (_selectedDuration == '14 days') {
      totalPrice *= 1.5;
    }

    return totalPrice;
  }

  // Setters
  void setCategory(SubscriptionLevel category) {
    debugPrintCustom('Change category $category');
    _selectedCategory = category;
    _selectedSingleItems.clear();
    notifyListeners();
  }

  void setDuration(String duration) {
    _selectedDuration = duration;
    notifyListeners();
  }

  void togglePackage(SubscriptionLevel package) {
    _selectedCategory = (_selectedCategory == package) ? null : package;
    notifyListeners();
  }

  void toggleSingleItem(String item) {
    if (_selectedCategory == soloPackage) {
      if (_selectedSingleItems[item] == true) {
        _selectedSingleItems.clear();
      } else {
        _selectedSingleItems.clear();
        _selectedSingleItems[item] = true;
      }
    } else {
      _selectedSingleItems.update(item, (value) => !value,
          ifAbsent: () => true);
    }
    notifyListeners();
  }

  double getSingleItemAdjustedPrice(String item) {
    double basePrice = singleItemPrices[item] ?? 0;

    if (_selectedDuration == '14 days') {
      basePrice *= 1.5;
    }

    return basePrice;
  }

  double getFullPackagesAdjustedPrice(SubscriptionLevel package) {
    double basePrice = 0;
    switch (package) {
      case SubscriptionLevel.premium:
        basePrice = _premiumPrice;
      case SubscriptionLevel.ghost:
        basePrice = _ghostPrice;
      default:
        return 0;
    }

    if (_selectedDuration == '14 days') {
      basePrice *= 1.5;
    }

    return basePrice;
  }

  // Private helper methods
  double _calculateSinglePackagePrice() {
    return _selectedSingleItems.entries
        .where((entry) => entry.value)
        .map((entry) => singleItemPrices[entry.key] ?? 0)
        .fold(0, (sum, price) => sum + price);
  }
}
