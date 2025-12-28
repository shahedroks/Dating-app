import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/swipe_data_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/components/chips/chips.dart';
import 'package:tutoke_app/ui/screens/onboarding/brief_introduction.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/demographics_modal.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/interests_modal.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/lifestyle_modal.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/relationship_goals_modal.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/report_modal/report_modal.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/title_edit.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/user_details_card.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/user_details_shimmer.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/user_image_card/user_image_card.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/capitalize_first_letter.dart';
import 'package:tutoke_app/ui/widgets/custom_modal_bottom_sheet.dart';

class SwipeUserView extends StatefulWidget {
  final dynamic userData;
  final String? actionSvgAsset;
  final bool isCurrentUser;
  final bool isMatched;
  final VoidCallback? onActionTap;

  const SwipeUserView({
    super.key,
    required this.userData,
    this.actionSvgAsset,
    this.isCurrentUser = false,
    this.isMatched = false,
    this.onActionTap,
  });

  @override
  State<SwipeUserView> createState() => _UserViewState();
}

class _UserViewState extends State<SwipeUserView> {
  bool isLoading = false;
  List<UserDataModel> candidateData = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // The class that holds the state of the widget
    // For some specific areas such as the aboutMe section etc.
    // Logic C V ~E whereas the C == CurrentUser and the E == IsEmpty values
    // In this case, the UI will only display sections if:
    //     The user is the current user, regardless of whether the section’s data is empty.
    //     The section’s data is not empty, regardless of whether the user is the current user.

    // Use candidateData if it's available; otherwise, use the initial widget data
    final swipeData = context.watch<SwipeDataProvider>();
    final user = swipeData.candidates.isNotEmpty
        ? swipeData.candidates[swipeData.currentIndex]
        : null;

    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pop(context);
      });

      return Container(
        color: kWhiteColor,
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    // Create the [basicDemographs] and [lifestyle] map
    // Create [basicDemographs] and [lifestyle] set with non-null and non-empty values
    // Parse chips from the comma-separated string
    final basicDemographsChips = UserDataModel.parseChipsFromList({
      if (user.gender.isNotEmpty) user.gender,
      if (user.age.isNotEmpty) '${user.age} years',
      if (user.height.isNotEmpty && double.tryParse(user.height)! > 50)
        '${user.height} cm',
      if (user.religion.isNotEmpty) user.religion,
    }.join(','));

    final lifestyleChips = UserDataModel.parseChipsFromList({
      if (user.pet.isNotEmpty) 'Pet: ${user.pet}',
      if (user.workout.isNotEmpty) 'Workout: ${user.workout}',
      if (user.drinking.isNotEmpty) 'Drinking: ${user.drinking}',
      if (user.smoking.isNotEmpty) 'Smoking: ${user.smoking}',
    }.join(','));

    return Scaffold(
      backgroundColor: kWhiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                UserImageCard(
                  imageAssetPaths: user.imageAssetPaths,
                  city: user.city,
                  distance: user.distance,
                  name: capitalizeFirstLetter(user.name),
                  age: user.age,
                  actionSvgAsset: widget.actionSvgAsset,
                  isCurrentUser: widget.isCurrentUser,
                  isMatched: widget.isMatched,
                  onBackTap: () =>
                      Navigator.pop(context, swipeData.currentIndex),
                  onActionTap: widget.onActionTap ??
                      () {
                        _showModal(ReportModal(
                          userId: widget.userData.id,
                          name: user.name,
                          isMatched: widget.isMatched,
                        ));
                      },
                  onLikeTap: () {
                    swipeData.detailViewSwipe(
                        context, user.id, CardSwiperDirection.right);
                    setState(() {});
                  },
                  onDislikeTap: () {
                    swipeData.detailViewSwipe(
                        context, user.id, CardSwiperDirection.left);
                    setState(() {});
                  },
                ),
                if (widget.isCurrentUser || user.lookingFor.isNotEmpty)
                  _buildDetailSection(
                    title: 'Looking for',
                    loading: isLoading,
                    content: Text(
                      user.lookingFor,
                      style: const TextStyle(
                        color: kDarkBlackColor,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 18.0,
                      ),
                    ),
                    onEdit: widget.isCurrentUser
                        ? () => _showModal(
                            RelationshipGoalsModal(onUpdate: _refreshUserData))
                        : null,
                  ),
                if (widget.isCurrentUser || user.about.isNotEmpty)
                  _buildDetailSection(
                    title: 'About me',
                    loading: isLoading,
                    content: Text(
                      user.about,
                      style: const TextStyle(
                        color: kDarkBlackColor,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 18.0,
                      ),
                    ),
                    onEdit: widget.isCurrentUser
                        ? () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BriefIntroduction(
                                    onUpdate: _refreshUserData),
                              ),
                            )
                        : null,
                  ),

                // ==== BASIC DEMOGRAPHICS SECTION ====
                if (widget.isCurrentUser || basicDemographsChips.isNotEmpty)
                  _buildDetailSection(
                    title: 'Basic Demographics',
                    loading: isLoading,
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (basicDemographsChips.isNotEmpty) const Gap(4),
                        Chips(chips: basicDemographsChips),
                        // if (basicDemographsChips.isNotEmpty &&
                        //     user.languageChips.isNotEmpty)
                        //   const Gap(24),
                        if (user.languageChips.isNotEmpty)
                          _buildDetailSection(
                            title: 'Languages',
                            loading: isLoading,
                            content: Chips(chips: user.languageChips),
                            padding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 0.0),
                          ),
                        // if (user.educationChips.isNotEmpty) const Gap(24),
                        if (user.educationChips.isNotEmpty)
                          _buildDetailSection(
                            title: 'Education',
                            loading: isLoading,
                            content: Chips(chips: user.educationChips),
                            padding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 0.0),
                          )
                      ],
                    ),
                    onEdit: widget.isCurrentUser
                        ? () => _showModal(
                            DemographicsModal(onUpdate: _refreshUserData))
                        : null,
                  ),
                if (widget.isCurrentUser || user.interestChips.isNotEmpty)
                  _buildDetailSection(
                    title: 'Interests',
                    loading: isLoading,
                    content: Chips(chips: user.interestChips),
                    onEdit: widget.isCurrentUser
                        ? () => _showModal(
                            InterestsModal(onUpdate: _refreshUserData))
                        : null,
                  ),
                if (widget.isCurrentUser || lifestyleChips.isNotEmpty)
                  _buildDetailSection(
                    title: 'Lifestyle',
                    loading: isLoading,
                    content: Chips(chips: lifestyleChips),
                    onEdit: widget.isCurrentUser
                        ? () => _showModal(
                            LifestyleModal(onUpdate: _refreshUserData))
                        : null,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _loadUserById() async {
    setState(() {
      isLoading = true;
    });
    try {
      final fetchedCandidateData = await ApiService.fetchProfileById(
        context,
        widget.userData.id.toString(),
      );
      if (!mounted) return;
      debugPrintCustom('Fetched candidate data is $fetchedCandidateData');
      setState(() {
        candidateData = fetchedCandidateData;
        isLoading = false;
      });
    } catch (e) {
      debugPrintCustom('Error loading user by id: $e');
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _showModal(Widget modalWidget) {
    showCustomModalBottomSheet(context, modalWidget);
  }

  void _refreshUserData() {
    _loadUserById();
  }

  Widget _buildDetailSection({
    required String title,
    required Widget content,
    EdgeInsetsGeometry padding =
        const EdgeInsets.symmetric(vertical: 20.0, horizontal: 18.0),
    VoidCallback? onEdit,
    bool loading = false,
  }) {
    return UserDetailCard(
      padding: padding,
      children: [
        TitleWidget(
          title: title,
          onEdit: onEdit,
        ),
        const Gap(12),
        loading ? const UserDetailShimmerWidget() : content,
      ],
    );
  }
}
