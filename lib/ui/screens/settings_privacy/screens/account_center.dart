import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/auth_controller.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/onboarding/birth_date.dart';
import 'package:tutoke_app/models/profile_list_items_model.dart';
import 'package:tutoke_app/ui/screens/onboarding/full_name.dart';
import 'package:tutoke_app/ui/screens/onboarding/self_photos.dart';
import 'package:tutoke_app/ui/components/avatar/svg_circle_avatar_with_shadow.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar.dart';
import 'package:tutoke_app/ui/widgets/dialogs/confirmation_dialog.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_title_center.dart';
import 'package:tutoke_app/ui/widgets/title_list.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/date_utils.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class AccountCenter extends StatelessWidget {
  const AccountCenter({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));
    final AuthController authController = AuthController();

    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        // List<ProfileListItemModel> preferencesListItems = [
        //   ProfileListItemModel(
        //     leadingIcon: 'assets/svgs/block.svg',
        //     name: 'Blocked Accounts',
        //     description: 'See a list of all accounts you blocked',
        //     targetWidget: const BlockedList(),
        //   ),
        // ];

        return BackBoxWithTitle(
          padding:
              const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 0),
          title: 'Account Center',
          centerTitle: true,
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      _buildUserAvatarSection(userProvider, context),
                      const SizedBox(height: 34),
                      TitleList(
                        heading: 'My Account',
                        items: _buildMyAccountListItems(
                            context, userProvider, profileController),
                      ),
                      const SizedBox(height: 12),
                      TitleList(
                        heading: 'Change Password',
                        items: _buildChangePasswordListItems(),
                      ),
                      const SizedBox(height: 12),
                      const Divider(
                        color: kThinGreyColor,
                        thickness: 1.0,
                        indent: 64.0,
                        endIndent: 64.0,
                      ),
                      const SizedBox(height: 12),
                      TitleList(
                        items: _buildDeleteAccountListItems(
                            context, profileController, authController),
                        titleTextStyle: const TextStyle(color: kPrimaryColor),
                        descriptionTextStyle:
                            const TextStyle(color: kPrimaryColor),
                        trailingIconColor: kPrimaryColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildUserAvatarSection(
      UserProvider userProvider, BuildContext context) {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              UserAvatar(
                radius: 50,
                imagePath: userProvider.serverImages?.first ?? '',
              ),
              Positioned(
                top: 0,
                right: 0,
                child: SvgCircleAvatarWithShadow(
                  radius: 15.0,
                  backgroundColor: kWhiteColor,
                  boxShadowColor: kWhiteColor,
                  blurRadius: 0,
                  offset: const Offset(0, 0),
                  svgAsset: 'assets/svgs/edit-icon.svg',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SelfPhotos(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            userProvider.name ?? 'No Name',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            userProvider.email ?? 'No Email',
            style: const TextStyle(
              color: Color(0xFF6E7887),
              fontSize: 12,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  List<ProfileListItemModel> _buildMyAccountListItems(BuildContext context,
      UserProvider userProvider, ProfileController profileController) {
    return [
      ProfileListItemModel(
        leadingIcon: 'assets/svgs/profile.svg',
        name: 'Name',
        description: userProvider.name ?? '',
        targetWidget: FullName(
          onContinuePressed: (formKey, textController) async {
            if (formKey.currentState!.validate()) {
              debugPrintCustom('User Name Input ${textController.text}');
              await profileController.updateFullName(
                  context, textController.text);
              Navigator.pop(context);
            }
          },
        ),
      ),
      ProfileListItemModel(
        leadingIcon: 'assets/svgs/phone.svg',
        name: 'Phone Number',
        description: userProvider.phone?.isNotEmpty == true
            ? userProvider.phone!
            : 'Not set',
      ),
      ProfileListItemModel(
        leadingIcon: 'assets/svgs/blobs.svg',
        name: 'Date of Birth',
        description: formatToYyyyMmDd(userProvider.dateOfBirth),
        targetWidget: BirthDate(
          onContinuePressed: (formKey, textController) async {
            if (formKey.currentState!.validate()) {
              debugPrintCustom('Date of Birth Input ${textController.text}');
              await profileController.updateDateOfBirth(
                  context, textController.text);
              Navigator.pop(context);
            }
          },
        ),
      ),
      ProfileListItemModel(
        leadingIcon: 'assets/svgs/email.svg',
        name: 'Email',
        description: userProvider.email ?? 'No Email',
      ),
    ];
  }

  List<ProfileListItemModel> _buildChangePasswordListItems() {
    return [
      ProfileListItemModel(
        leadingIcon: 'assets/svgs/lock.svg',
        name: 'Password',
        description: '*************',
      ),
    ];
  }

  List<ProfileListItemModel> _buildDeleteAccountListItems(BuildContext context,
      ProfileController profileController, AuthController authController) {
    return [
      ProfileListItemModel(
        leadingIcon: 'assets/svgs/delete.svg',
        name: 'Delete Account',
        description: 'Delete your account',
        dialogWidget: ConfirmationDialog(
          title: 'Delete Account',
          content: 'Are you sure you want to delete your account?',
          confirmText: 'Confirm',
          onConfirm: () async {
            try {
              final response = await profileController.deleteMyProfile(context);
              if (response) {
                Fluttertoast.showToast(
                  msg: 'Account deleted successfully',
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: kPrimaryBlackColor,
                  fontSize: 16,
                );
                await authController.handleGoogleSignOut(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
                );
              } else {
                Fluttertoast.showToast(
                  msg: 'Failed to delete account. Please try again',
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: kPrimaryColor,
                  fontSize: 16,
                );
              }
            } catch (e) {
              // Handle unexpected errors
              Fluttertoast.showToast(
                msg: 'An error occurred: $e',
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: kPrimaryColor,
                fontSize: 16,
              );
            }
          },
          onCancel: () => Navigator.pop(context),
        ),
      ),
    ];
  }
}
