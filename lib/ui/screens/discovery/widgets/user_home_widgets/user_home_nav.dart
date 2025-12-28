import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/onboarding/nearby_preference.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/screens/settings_and_privacy.dart';
import 'package:tutoke_app/providers/subscription_tab_controller_provider.dart';
import 'package:tutoke_app/ui/screens/subscription/screens/subscribe_view.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_detail_view.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class UserHomeNav extends StatelessWidget {
  const UserHomeNav({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));
    // TODO: Show subscription icon dynamically
    // final subscriptionProvider = Provider.of<SubscriptionProvider>(context);

    final double screenHeight = MediaQuery.of(context).size.height;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // ===== AVATAR TITLE AND MESSAGE =====
        Image.asset(
          'assets/images/logo.png',
          height: screenHeight * 0.05,
          fit: BoxFit.contain,
        ),
        const Gap(28),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SvgPicture.asset(
                'assets/svgs/ghost-mode.svg',
                height: 22.0,
                semanticsLabel: 'Notification Icon',
              ),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) {
                    context
                        .read<SubscriptionTabControllerProvider>()
                        .resetIndexTo(1);
                    return const SubscriptionView();
                  }),
                ),
                child: SvgPicture.asset(
                  'assets/svgs/shop.svg',
                  height: 24.0,
                  semanticsLabel: 'Go to Shop Icon',
                ),
              ),
              SvgPicture.asset(
                'assets/svgs/bell.svg',
                height: 22.0,
                semanticsLabel: 'Notification Icon',
              ),
              GestureDetector(
                onTap: () async {
                  final signal = Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const NearbyPreference(isRegistration: false),
                    ),
                  );
                  if (signal is bool && signal == true) {
                    debugPrintCustom('Signal: $signal');
                  }
                },
                child: SvgPicture.asset(
                  'assets/svgs/filter.svg',
                  height: 16.0,
                  semanticsLabel: 'Filter Icon',
                ),
              ),
            ],
          ),
        ),
        Consumer<UserProvider>(
          builder: (context, userProvider, child) {
            final imagePath = (userProvider.serverImages?.isNotEmpty ?? false)
                ? userProvider.serverImages!.first
                : 'assets/images/default_profile.png';
            return InkWell(
              onTap: () async {
                final currentUserData =
                    await fetchProfile(context, profileController);
                if (!context.mounted) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserDetailView(
                      isCurrentUser: true,
                      userData: currentUserData,
                      actionSvgAsset: 'assets/svgs/settings-white.svg',
                      onActionTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SettingsPrivacy(),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
              child: UserAvatar(
                radius: 20.0,
                imagePath: imagePath,
              ),
            );
          },
        ),
      ],
    );
  }

  Future<UserDataModel> fetchProfile(
      BuildContext context, ProfileController profileController) async {
    debugPrintCustom('Just starting to fetch Profile');
    await profileController.fetchMyProfile(context);
    if (!context.mounted) return UserDataModel.empty();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    UserDataModel userData = UserDataModel.fromUserProvider(userProvider);
    debugPrintCustom('User home nav fetched UserData: ${userData.toString()}');
    return userData;
  }
}
