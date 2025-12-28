import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/subscription_level_enum.dart';

class SubscriptionFeatures {
  final SubscriptionLevel level;
  final ThemeData theme;
  final bool basicFilters; // both
  final bool hasAdvancedFilters; // both
  final bool seePremiumUsersOrFreeFilter;
  final bool seeWhoLikesYou;
  final int swipeLimit;
  final bool appearsInSwipes;
  final int maxMessagesPerUser; // both
  final bool blueTicksInMessages; // both
  final bool unsendMessages;

  SubscriptionFeatures({
    required this.level,
    required this.theme,
    this.basicFilters = true,
    this.hasAdvancedFilters = false,
    this.seePremiumUsersOrFreeFilter = false,
    this.seeWhoLikesYou = false,
    this.swipeLimit = 50, // server based
    this.appearsInSwipes = true, // server based
    this.maxMessagesPerUser = 0,
    this.blueTicksInMessages = false,
    this.unsendMessages = false,
  });
}
