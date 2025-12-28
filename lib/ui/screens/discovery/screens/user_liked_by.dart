import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_liked_by_widgets/user_liked_by_card.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_liked_by_widgets/user_liked_by_shimmer.dart';
import 'package:tutoke_app/ui/widgets/empty_widget.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/navigation_utils.dart';

class UserLikedBy extends StatefulWidget {
  const UserLikedBy({super.key});

  @override
  State<UserLikedBy> createState() => _UserLikedByState();
}

class _UserLikedByState extends State<UserLikedBy> {
  bool isLoading = true;
  List<UserDataModel> likedByCandidates = [];

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark, // Default for light backgrounds
      statusBarBrightness: Brightness.light, // Default for dark icons
      systemNavigationBarColor: Colors.white, // Default for navigation bar
      systemNavigationBarIconBrightness:
          Brightness.dark, // Default for dark icons
    ));
    _loadLikedByUsers();
  }

  Future<void> _refreshLikedByUsers() async {
    setState(() {
      isLoading = true;
    });
    await _loadLikedByUsers();
  }

  Widget _buildLikedByUserList() {
    return Stack(
      children: [
        GridView.builder(
          clipBehavior: Clip.none,
          itemCount: likedByCandidates.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            mainAxisSpacing: 8.0,
            crossAxisSpacing: 8.0,
          ),
          itemBuilder: (context, index) {
            return LikedByImageCard(likedByUser: likedByCandidates[index]);
          },
        ),
        Positioned(
          bottom: 0.0,
          right: 50.0,
          left: 50.0,
          child: SizedBox(
            child: SolidButton(
              bgColor: kPremiumPricingColor,
              textColor: kPrimaryBlackColor,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                fontSize: 17,
              ),
              padding: const EdgeInsets.symmetric(vertical: 14.0),
              onPressed: () {
                navigateToSubscriptionView(
                  context: context,
                  scrollToKey: 'likedBy',
                  singleItemToSelect: 'See who likes you',
                );
              },
              text: 'See Your Secret Admirers',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return buildLoadingShimmer(); // Show shimmer loading
    } else if (likedByCandidates.isEmpty) {
      return const SingleChildScrollView(
        physics:
            AlwaysScrollableScrollPhysics(), // Ensures it can always be scrolled
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Center vertically
              children: [
                EmptyWidget(
                  title: 'Please Come back later',
                  icon: Icons.sort_by_alpha_rounded,
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      return _buildLikedByUserList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false, // Disable the back arrow
          scrolledUnderElevation: 0.0,
          surfaceTintColor: Colors.transparent,
          title: const Text(
            'Secret Admirer',
            style: TextStyle(
              color: Colors.black,
              fontSize: 28.0,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
            ),
          ),
          titleSpacing: 0.0,
          elevation: 0.0,
        ),
        body: RefreshIndicator(
          onRefresh: _refreshLikedByUsers,
          child: Center(child: _buildBody()),
        ),
      ),
    );
  }

  // Fetch data from the API
  Future<void> _loadLikedByUsers() async {
    try {
      final fetchedCandidates = await ApiService.fetchLikedByUsers(context);
      if (!mounted) return;

      debugPrintCustom('Fetched liked by users is $fetchedCandidates');

      setState(() {
        likedByCandidates = fetchedCandidates;
        isLoading = false; // Stop loading after data is fetched
      });

      debugPrintCustom('Processed Liked Users: $likedByCandidates');
    } catch (e) {
      debugPrintCustom('Error loading liked by users: $e');
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}
