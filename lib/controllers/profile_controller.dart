import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/relationship_goal_enum.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/providers/user_provider.dart';

class ProfileController {
  final UserProvider _userProvider;

  ProfileController(this._userProvider);

  // Helper method to handle API response and update the provider
  // Single Field Update:
  //     If field is provided and data is a Map containing that field, the function
  //     treats it as a single field update.
  //     The function retrieves the updated value for that specific field
  //     from the API response and updates it in the [_userProvider].

  // Multiple Fields Update:
  //     If data is a Map<String, dynamic> and no specific field is provided,
  //     the function treats it as a multiple fields update.
  //     The function loops through each key-value pair in the data map,
  //     retrieves the updated values from the API response, and updates
  //      the corresponding fields in the [_userProvider].

  // Invalid Data Handling:
  //     If the data doesn't match the expected format, the function logs a message indicating an invalid format.
  Future<void> _handleProfileUpdate(BuildContext context, dynamic data,
      [String? field]) async {
    debugPrintCustom('Handle profile update data $data');
    try {
      final updateResponse =
          await ApiService.updateCurrentUserProfile(context, data);

      if (updateResponse != null && updateResponse['data'] != null) {
        if (field != null &&
            data is Map<String, dynamic> &&
            data.containsKey(field)) {
          // Single field update
          final updatedValue = updateResponse['data'][field];
          if (updatedValue != null) {
            _userProvider.updateFields(field, updatedValue);
          } else {
            debugPrintCustom('Field "$field" not found in response data');
            throw Exception('Field "$field" not found in response data');
          }
        } else if (data is Map<String, dynamic>) {
          // Multiple fields update
          data.forEach((key, value) {
            final updatedValue = updateResponse['data'][key];
            if (updatedValue != null) {
              _userProvider.updateFields(key, updatedValue);
            } else {
              debugPrintCustom('Field "$key" not found in response data');
              throw Exception('Field "$key" not found in response data');
            }
          });
        } else {
          debugPrintCustom('Invalid data format');
          throw Exception('Invalid data format');
        }
      }
    } catch (e) {
      debugPrintCustom('Error updating profile: $e');
    }
  }

  // ########################## FETCH PROFILE ##########################
  Future<void> fetchMyProfile(BuildContext context) async {
    try {
      final profileResponse = await ApiService.fetchCurrentUserData(context);
      debugPrintCustom(
          'Current User profile data response ${profileResponse?['data']}');
      debugPrintCustom('User accessToken ${_userProvider.accessToken}');
      if (profileResponse != null && profileResponse['data'] != null) {
        _userProvider.updateProfileFromServer(profileResponse['data']);
      }
    } catch (e) {
      debugPrintCustom('Error fetching user profile: $e');
    }
  }

  // ########################## UPDATE PROFILE ##########################

  Future<void> updateRelationshipGoal(
      BuildContext context, List<RelationshipGoal> relationGoals) async {
    final goalDescriptions =
        relationGoals.map((goal) => goal.description).join(',');
    final data = {'lookingFor': goalDescriptions};
    await _handleProfileUpdate(context, data, 'lookingFor');
  }

  Future<void> updateAboutMe(BuildContext context, String aboutText) async {
    final data = {'about': aboutText};
    await _handleProfileUpdate(context, data, 'about');
  }

  Future<void> updateFullName(BuildContext context, String fullNameText) async {
    final data = {'name': fullNameText};
    await _handleProfileUpdate(context, data, 'name');
  }

  Future<void> updatePhoneNumber(BuildContext context, String phoneText) async {
    final data = {'phone': phoneText};
    await _handleProfileUpdate(context, data, 'phone');
  }

  Future<void> updateDateOfBirth(BuildContext context, String dobText) async {
    final data = {'dateOfBirth': dobText};
    await _handleProfileUpdate(context, data, 'dateOfBirth');
  }

  Future<void> updateDemographics(
      BuildContext context, Map<String, dynamic> demographs) async {
    debugPrintCustom('message $demographs');
    await _handleProfileUpdate(context, demographs);
  }

  Future<void> updateInterests(BuildContext context, String interests) async {
    debugPrintCustom('message $interests');
    final data = {'interests': interests};
    await _handleProfileUpdate(context, data, 'interests');
  }

  Future<void> updateLifestyle(
      BuildContext context, Map<String, dynamic> lifestyles) async {
    debugPrintCustom('message $lifestyles');
    await _handleProfileUpdate(context, lifestyles);
  }

  Future<void> updatePreferences(
      BuildContext context, Map<String, dynamic> preferences) async {
    debugPrintCustom('message $preferences');
    await _handleProfileUpdate(context, preferences);
  }

  //  ########################## FETCH PROFILE ##########################
  Future<bool> deleteMyProfile(BuildContext context) async {
    try {
      final profileResponse =
          await ApiService.deleteCurrentUserProfile(context);
      return profileResponse;
    } catch (e) {
      debugPrintCustom('Error deleting user profile: $e');
      return false;
    }
  }
}
