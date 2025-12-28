import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/auth_controller.dart';
import 'package:tutoke_app/models/profile_list_items_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/screens/account_center.dart';
import 'package:tutoke_app/ui/screens/onboarding/nearby_preference.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/screens/personal_details.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/interests_modal.dart';
import 'package:tutoke_app/ui/screens/subscription/screens/subscribe_view.dart';
import 'package:tutoke_app/ui/widgets/dialogs/confirmation_dialog.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_title_center.dart';
import 'package:tutoke_app/ui/widgets/title_list.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class SettingsPrivacy extends StatelessWidget {
  const SettingsPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = AuthController();
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        List<ProfileListItemModel> aboutMeListItems = [
          ProfileListItemModel(
            isAvatar: true,
            leadingIcon: userProvider.serverImages?.first ?? '',
            name: 'Accounts Center',
            description: 'Phone Number, Password, Security, ...',
            targetWidget: const AccountCenter(),
          ),
        ];

        List<ProfileListItemModel> profileSettingsListItems = [
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/profile-filled.svg',
            name: 'Personal Details',
            description: 'Gender, Age, Height, Religion, Education, Smoking...',
            targetWidget: const PersonalDetails(),
          ),
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/compass-filled.svg',
            name: 'Distance and Age Preference',
            description: 'Distance, Age...',
            targetWidget: const NearbyPreference(),
          ),
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/interests.svg',
            name: 'Interests',
            description: userProvider.interests?.join(', ') ?? '',
            modalWidget: const InterestsModal(),
          ),
        ];

        List<ProfileListItemModel> generalListItems = [
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/wallet-filled.svg',
            name: 'Subscriptions',
            description: 'Mpesa, MasterCard',
            targetWidget: const SubscriptionView(),
          ),
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/religion-filled.svg',
            name: 'Terms and Conditions',
            description: 'Read and agree to our policies',
          ),
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/help-filled.svg',
            name: 'Help',
            description: 'Find answers to your questions',
          ),
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/thumbs-up-filled.svg',
            name: 'Rate Us',
            description: '⭐⭐⭐⭐⭐',
          ),
        ];

        List<ProfileListItemModel> logoutAccountListItem = [
          ProfileListItemModel(
            leadingIcon: 'assets/svgs/logout-filled.svg',
            name: 'Logout',
            description: 'Sign out of your account',
            dialogWidget: ConfirmationDialog(
              title: 'Comeback Soon!?',
              content: 'Are you sure you want to logout of this app?',
              confirmText: 'Yes',
              cancelText: 'No',
              onCancel: () => Navigator.pop(context),
              onConfirm: () async {
                await authController.handleGoogleSignOut(context);
              },
            ),
          ),
        ];

        return BackBoxWithTitle(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 0),
          title: 'Settings and Privacy',
          centerTitle: true,
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 16,
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search settings...",
                      hintStyle: const TextStyle(color: kLightBlackColor),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: kLightBlackColor,
                        size: 24,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.all(8),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                    ),
                  ),
                ),
                TitleList(
                  heading: 'Your Account',
                  items: aboutMeListItems,
                ),
                const SizedBox(height: 12),
                TitleList(
                  heading: 'Profile Settings',
                  items: profileSettingsListItems,
                ),
                const SizedBox(height: 12),
                TitleList(
                  heading: 'General',
                  items: generalListItems,
                ),
                TitleList(
                  items: logoutAccountListItem,
                  titleTextStyle: const TextStyle(color: kPrimaryColor),
                  descriptionTextStyle: const TextStyle(color: kPrimaryColor),
                  trailingIconColor: kPrimaryColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
