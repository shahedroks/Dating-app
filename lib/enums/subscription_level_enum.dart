enum SubscriptionLevel {
  ghost,
  premium,
  singlePurchase,
  free,
}

extension PackageTypeExtension on SubscriptionLevel {
  String get label {
    switch (this) {
      case SubscriptionLevel.singlePurchase:
        return "Solo";
      case SubscriptionLevel.premium:
        return "Premium";
      case SubscriptionLevel.ghost:
        return "Ghost";
      default:
        return "Free";
    }
  }
}
