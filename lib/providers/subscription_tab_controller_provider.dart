import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/subscription_level_enum.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';

class SubscriptionTabControllerProvider extends ChangeNotifier {
  final List<SubscriptionLevel> tabPackages = [
    SubscriptionLevel.singlePurchase,
    SubscriptionLevel.premium,
    SubscriptionLevel.ghost
  ];
  int _currentIndex = 1;
  TabController? _tabController;
  final ScrollController _scrollController = ScrollController();

  // Map to store keys for scrollable items
  final Map<String, GlobalKey> _namedKeys = {};

  // Getters
  int get currentIndex => _currentIndex;
  TabController? get tabController => _tabController;
  SubscriptionLevel get currentCategory => tabPackages[_currentIndex];
  ScrollController get scrollController => _scrollController;

  // Initialize TabController
  void initializeController(
      TickerProvider vsync, SubscriptionChoicesModel subscriptionChoicesModel) {
    _tabController ??= TabController(
      initialIndex: _currentIndex,
      length: tabPackages.length,
      vsync: vsync,
    );

    _tabController?.addListener(() {
      if (_tabController?.indexIsChanging ?? true) return;
      _currentIndex = _tabController!.index;
      final SubscriptionLevel category = tabPackages[_currentIndex];
      subscriptionChoicesModel.setCategory(category);
      notifyListeners();
    });
  }

  // Reset TabController to [index] tab
  void resetIndexTo(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      _tabController?.animateTo(index);
    }
  }

  // Change tab programmatically
  void changeTab(int index) {
    if (index < 0 || index >= tabPackages.length) return;
    _currentIndex = index;
    _tabController?.animateTo(index);
    notifyListeners();
  }

// Register a key for an item
  void registerNamedKey(String name, GlobalKey key) {
    _namedKeys[name] = key;
  }

  // Scroll to a specific item by key
  void scrollToKey(String name) {
    final key = _namedKeys[name];
    if (key != null && _scrollController.hasClients) {
      final context = key.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  // Dispose TabController
  void disposeController() {
    _tabController?.dispose();
    _scrollController.dispose();
    notifyListeners();
  }
}
