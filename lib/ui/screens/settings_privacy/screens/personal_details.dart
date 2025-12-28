import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/profile_list_items_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/demographics_modal.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/lifestyle_modal.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/relationship_goals_modal.dart';
import 'package:tutoke_app/ui/screens/onboarding/brief_introduction.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_title_center.dart';
import 'package:tutoke_app/ui/widgets/title_list.dart';

class PersonalDetails extends StatelessWidget {
  const PersonalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BackBoxWithTitle(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 0),
      title: 'Account Center',
      centerTitle: true,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer<UserProvider>(
              builder: (context, userProvider, _) {
                List<ProfileListItemModel> aboutMeListItems = [
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/brief.svg',
                    name: 'Brief Introduction',
                    description: userProvider.about ??
                        'A good listener who loves to talk...',
                    targetWidget: const BriefIntroduction(
                      continueButtonText: "Save",
                    ),
                  ),
                ];

                List<ProfileListItemModel> relationshipGoalsListItems = [
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/eye.svg',
                    name: 'Looking for',
                    description: userProvider.lookingFor ?? '',
                  ),
                ];

                List<ProfileListItemModel> demographicsListItems = [
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/calendar.svg',
                    name: 'Gender',
                    description: userProvider.gender ?? '',
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/ruler.svg',
                    name: 'Height',
                    description: userProvider.height ?? '',
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/languages.svg',
                    name: 'Languages',
                    description: userProvider.languages?.join(',') ?? '',
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/books.svg',
                    name: 'Education',
                    description: (userProvider.education ?? []).join(', '),
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/religion.svg',
                    name: 'Religion',
                    description: userProvider.religion ?? '',
                  ),
                ];

                List<ProfileListItemModel> lifestyleListItems = [
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/pet.svg',
                    name: 'Pets',
                    description: userProvider.pet ?? '',
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/ruler.svg',
                    name: 'Workout',
                    description: userProvider.workout ?? '',
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/smoking.svg',
                    name: 'Smoking',
                    description: userProvider.smoking ?? '',
                  ),
                  ProfileListItemModel(
                    leadingIcon: 'assets/svgs/drink.svg',
                    name: 'Drinking',
                    description: userProvider.drinking ?? '',
                  ),
                ];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleList(
                      heading: 'About Me',
                      items: aboutMeListItems,
                    ),
                    const SizedBox(height: 12),
                    TitleList(
                      heading: 'Relationship Goals',
                      items: relationshipGoalsListItems,
                      modalWidget: const RelationshipGoalsModal(),
                    ),
                    const SizedBox(height: 12),
                    TitleList(
                      heading: 'Demographics',
                      items: demographicsListItems,
                      modalWidget: const DemographicsModal(),
                    ),
                    const SizedBox(height: 12),
                    TitleList(
                      heading: 'LifeStyle',
                      items: lifestyleListItems,
                      modalWidget: const LifestyleModal(),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
