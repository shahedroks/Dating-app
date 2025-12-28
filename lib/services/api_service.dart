import 'package:flutter/material.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/data/dummy_data_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// API Service with Dummy Data - Returns realistic mock data for UI-only mode
class ApiService {
  // ################################################################
  // ############## USER AUTHENTICATION AND REGISTRATION ############
  // ################################################################

  static Future<void> sendRegistrationData(BuildContext context) async {
    debugPrintCustom('Stub: sendRegistrationData called (no API call)');
    // No-op for UI-only mode
  }

  static Future<bool> sendAuthData(BuildContext context) async {
    debugPrintCustom('Stub: sendAuthData called (no API call)');
    return false; // Return false to indicate no auth
  }

  static Future<bool> sendLoginData(BuildContext context) async {
    debugPrintCustom('Stub: sendLoginData called (no API call)');
    return false; // Return false to indicate no login
  }

  static Future<bool> verifyToken(String token) async {
    debugPrintCustom('Stub: verifyToken called (no API call)');
    return false;
  }

  // ################################################################
  // ########################## LOCATION SERVICES ###################
  // ################################################################
  static Future<dynamic> sendLocationData(BuildContext context) async {
    debugPrintCustom('Stub: sendLocationData called (no API call)');
    return null;
  }

  // ######################################################################
  // ########################## PROFILE MANAGEMENT ########################
  // ######################################################################
  static Future<Map<String, dynamic>?> fetchCurrentUserData(
      BuildContext context) async {
    debugPrintCustom('Stub: fetchCurrentUserData called (no API call)');
    return null; // Return null for no user data
  }

  static Future<List<UserDataModel>> fetchProfileById(
      BuildContext context, String userId) async {
    debugPrintCustom('Dummy: fetchProfileById called - returning dummy user profile');
    await Future.delayed(const Duration(milliseconds: 300));
    final users = DummyDataService.getDummyUsers();
    final user = users.firstWhere(
      (u) => u.id.toString() == userId,
      orElse: () => users.first,
    );
    final age = int.tryParse(user.age) ?? 25;
    final now = DateTime.now();
    final birthYear = now.year - age;
    return [UserDataModel.fromJson({
      'userId': user.id,
      'name': user.name,
      'assets': user.imageAssetPaths.map((url) => {'url': url}).toList(),
      'room': user.room ?? 'room_${user.id}',
      'gender': user.gender,
      'dateOfBirth': '$birthYear-01-15',
      'lookingFor': user.lookingFor,
      'about': user.about,
      'height': user.height,
      'religion': user.religion,
      'pet': user.pet,
      'workout': user.workout,
      'drinking': user.drinking,
      'smoking': user.smoking,
      'languages': user.languageChips.keys.join(','),
      'education': user.educationChips.keys.join(','),
      'interests': user.interestChips.keys.join(','),
    })];
  }

  static Future<Map<String, dynamic>?> updateCurrentUserProfile(
      BuildContext context, dynamic data) async {
    debugPrintCustom('Stub: updateCurrentUserProfile called (no API call)');
    return null;
  }

  static Future<dynamic> uploadProfileImages(BuildContext context) async {
    debugPrintCustom('Stub: uploadProfileImages called (no API call)');
    return null;
  }

  static Future<bool> deleteCurrentUserProfile(BuildContext context) async {
    debugPrintCustom('Stub: deleteCurrentUserProfile called (no API call)');
    return false;
  }

  // ###################################################################
  // ########################## FEED MANAGEMENT ########################
  // ###################################################################
  static Future<List<UserDataModel>> fetchFeeds(BuildContext context) async {
    debugPrintCustom('Dummy: fetchFeeds called - returning dummy users');
    // Add a small delay to simulate network request
    await Future.delayed(const Duration(milliseconds: 500));
    return DummyDataService.getDummyUsers();
  }

  static Future<List<UserDataModel>> fetchLikedByUsers(
      BuildContext context) async {
    debugPrintCustom('Dummy: fetchLikedByUsers called - returning dummy liked users');
    await Future.delayed(const Duration(milliseconds: 500));
    return DummyDataService.getDummyLikedByUsers();
  }

  // ########################## MATCHING MANAGEMENT ####################
  static Future swipeUser(BuildContext context, swipeData) async {
    debugPrintCustom('Stub: swipeUser called (no API call)');
    return {
      'data': {
        'was_swiped': {'swipe': 'RIGHT'},
        'swipe': {'swipe': 'LEFT'},
      }
    }; // Return stub response to prevent match popups
  }

  static Future getMatchesList(BuildContext context) async {
    debugPrintCustom('Dummy: getMatchesList called - returning dummy matches');
    await Future.delayed(const Duration(milliseconds: 500));
    final users = DummyDataService.getDummyUsers().take(3).toList();
    // Return data in the format MatchController expects (fromJson structure)
    final now = DateTime.now();
    return {
      'data': users.map((user) {
        final age = int.tryParse(user.age) ?? 25;
        final birthYear = now.year - age;
        return {
          'userId': user.id,
          'name': user.name,
          'assets': user.imageAssetPaths.map((url) => {'url': url}).toList(),
          'room': user.room ?? 'room_${user.id}',
          'gender': user.gender,
          'dateOfBirth': '$birthYear-01-15', // Calculate DOB from age
          'lookingFor': user.lookingFor,
          'about': user.about,
          'height': user.height,
          'religion': user.religion,
          'pet': user.pet,
          'workout': user.workout,
          'drinking': user.drinking,
          'smoking': user.smoking,
          'languages': user.languageChips.keys.join(','),
          'education': user.educationChips.keys.join(','),
          'interests': user.interestChips.keys.join(','),
        };
      }).toList()
    };
  }

  static Future unmatchUser(BuildContext context, unmatchData) async {
    debugPrintCustom('Stub: unmatchUser called (no API call)');
    return {'data': {}};
  }

  // ########################## MESSAGING ##############################
  static Future getMessageListById(BuildContext context, String userId) async {
    debugPrintCustom('Dummy: getMessageListById called - returning dummy messages');
    await Future.delayed(const Duration(milliseconds: 300));
    final messages = DummyDataService.getDummyMessages(userId);
    return {
      'data': messages.map((msg) => {
        'id': msg.messageId,
        'message': msg.messageContent,
        'userId': msg.senderId,
        'toUserId': msg.receiverId,
        'createdAt': msg.timestamp.toIso8601String(),
        'isRead': msg.isRead,
      }).toList()
    };
  }

  static Future getConversationList(BuildContext context) async {
    debugPrintCustom('Dummy: getConversationList called - returning dummy conversations');
    await Future.delayed(const Duration(milliseconds: 500));
    final conversations = DummyDataService.getDummyConversations();
    final now = DateTime.now();
    return {
      'data': conversations.map((conv) {
        final user = conv.userData;
        final age = int.tryParse(user.age) ?? 25;
        final birthYear = now.year - age;
        return {
          'name': conv.name,
          'msgCount': conv.msgCount,
          'isOnline': conv.isOnline,
          'assets': user.imageAssetPaths.map((url) => {'url': url}).toList(),
          'room': user.room ?? 'room_${user.id}',
          'meta': {
            'message': conv.message,
            'createdAt': conv.parsedTimestamp.toIso8601String(),
          },
          // Include user data fields for UserDataModel.fromJson
          'userId': user.id,
          'gender': user.gender,
          'dateOfBirth': '$birthYear-01-15', // Calculate DOB from age
          'lookingFor': user.lookingFor,
          'about': user.about,
          'height': user.height,
          'religion': user.religion,
          'pet': user.pet,
          'workout': user.workout,
          'drinking': user.drinking,
          'smoking': user.smoking,
          'languages': user.languageChips.keys.join(','),
          'education': user.educationChips.keys.join(','),
          'interests': user.interestChips.keys.join(','),
        };
      }).toList()
    };
  }

  // ########################## REPORT AND BLOCKING ####################
  static Future reportUser(BuildContext context, userReportedData) async {
    debugPrintCustom('Stub: reportUser called (no API call)');
    return {'data': {}};
  }

  static Future blockUserList(BuildContext context) async {
    debugPrintCustom('Stub: blockUserList called (no API call)');
    return {'data': []}; // Return empty blocked users list
  }

  static Future blockUserStatus(BuildContext context, blockData) async {
    debugPrintCustom('Stub: blockUserStatus called (no API call)');
    return {'data': {}};
  }
}
