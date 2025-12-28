import 'package:tutoke_app/enums/subscription_level_enum.dart';
import 'package:tutoke_app/models/subscription_features_model.dart';
import 'package:tutoke_app/util/theme/light_theme.dart';

final ghostFeatures = SubscriptionFeatures(
  level: SubscriptionLevel.ghost,
  theme: lightTheme,
  basicFilters: true,
  hasAdvancedFilters: true,
  seePremiumUsersOrFreeFilter: true,
  seeWhoLikesYou: true,
  swipeLimit: 0, // Unlimited swipes
  appearsInSwipes: false,
  maxMessagesPerUser: 2,
  blueTicksInMessages: true,
  unsendMessages: true,
);

final premiumFeatures = SubscriptionFeatures(
  level: SubscriptionLevel.premium,
  theme: lightTheme,
  basicFilters: true,
  hasAdvancedFilters: true,
  seePremiumUsersOrFreeFilter: true,
  seeWhoLikesYou: true,
  swipeLimit: 0, // Unlimited swipes
  appearsInSwipes: true,
  maxMessagesPerUser: 2,
  blueTicksInMessages: true,
  unsendMessages: true,
);

final singlePurchaseFeatures = SubscriptionFeatures(
  level: SubscriptionLevel.singlePurchase,
  theme: lightTheme,
  basicFilters: true,
  hasAdvancedFilters: false, // depending on subscription
  seePremiumUsersOrFreeFilter: false,
  seeWhoLikesYou: false, // depending on subscription
  swipeLimit: 100, // depending on subscription
  appearsInSwipes: true,
  maxMessagesPerUser: 2,
  blueTicksInMessages: false,
  unsendMessages: false,
);

final freeFeatures = SubscriptionFeatures(
  level: SubscriptionLevel.free,
  theme: lightTheme,
  basicFilters: true,
  hasAdvancedFilters: false, // depending on subscription
  seePremiumUsersOrFreeFilter: false,
  seeWhoLikesYou: false, // depending on subscription
  swipeLimit: 50, // depending on subscription
  appearsInSwipes: true,
  maxMessagesPerUser: 2,
  blueTicksInMessages: false,
  unsendMessages: false,
);
