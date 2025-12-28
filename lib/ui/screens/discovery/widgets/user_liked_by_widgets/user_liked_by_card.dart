import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/swiper_candidate_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/subscription_features_provider.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_detail_view.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/capitalize_first_letter.dart';
import 'package:tutoke_app/util/helpers/navigation_utils.dart';

class LikedByImageCard extends StatelessWidget {
  final UserDataModel likedByUser;

  const LikedByImageCard({
    super.key,
    required this.likedByUser,
  });

  @override
  Widget build(BuildContext context) {
    final userData = SwipeCandidateModel(
      id: likedByUser.id,
      name: capitalizeFirstLetter(likedByUser.name),
      age: likedByUser.age,
      imageAssetPaths: likedByUser.imageAssetPaths,
      city: likedByUser.city,
      distance: likedByUser.distance,
      lookingFor: '🤔 Still figuring it out',
    );
    debugPrintCustom('Liked by data before displaying $userData');

    return Consumer<SubscriptionProvider>(
        builder: (context, subscriptionProvider, child) {
      final features = subscriptionProvider.currentFeatures;
      return InkWell(
        onTap: () {
          if (!features.seeWhoLikesYou) {
            navigateToSubscriptionView(
              context: context,
              scrollToKey: 'likedBy',
              singleItemToSelect: 'See who likes you',
            );
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return UserDetailView(userData: userData);
            }));
          }
        },
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(
                  Radius.circular(16),
                ),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    likedByUser.imageAssetPaths[0],
                  ),
                ),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(16)),
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, kSecondaryColor],
                ),
              ),
            ),
            Positioned(
              bottom: 25,
              left: 20,
              child: Text(
                '${capitalizeFirstLetter(likedByUser.name)}, ${likedByUser.age}',
                style: const TextStyle(
                  color: kWhiteColor,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 28,
                ),
              ),
            ),

            // blur
            if (!features.seeWhoLikesYou)
              Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: BackdropFilter(
                      blendMode: BlendMode.src,
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        color: Colors.transparent,
                      ),
                    ),
                  ))
          ],
        ),
      );
    });
  }
}
