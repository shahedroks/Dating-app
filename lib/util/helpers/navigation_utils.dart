import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_detail_view_swiper.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';
import 'package:tutoke_app/providers/subscription_tab_controller_provider.dart';
import 'package:tutoke_app/ui/screens/subscription/screens/subscribe_view.dart';

Future<dynamic> navigateToUserView(BuildContext context, UserDataModel userData,
    {bool? isMatched}) {
  return Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => SwipeUserView(
        userData: userData,
        isMatched: isMatched ?? false, // Default to false if isMatched is null
      ),
    ),
  );
}

void navigateToSubscriptionView({
  required BuildContext context,
  required String scrollToKey,
  required String singleItemToSelect,
}) {
  final tabProvider = context.read<SubscriptionTabControllerProvider>();
  final subscriptionChoicesModel = context.read<SubscriptionChoicesModel>();

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) {
        tabProvider.resetIndexTo(0);
        subscriptionChoicesModel.setDuration('14 days');
        subscriptionChoicesModel.toggleSingleItem(singleItemToSelect);
        subscriptionChoicesModel.selectedSingleItems[singleItemToSelect] = true;

        return SubscriptionView(
          onInit: () {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              tabProvider.scrollToKey(scrollToKey);
            });
          },
        );
      },
    ),
  );
}
