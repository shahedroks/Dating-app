import 'package:flutter/material.dart';
import 'package:tutoke_app/models/match_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Match Controller - Uses API service with dummy data
class MatchController {
  static Future<List<UserMatchModel>> loadMatches(BuildContext context) async {
    try {
      final matchListResponse = await ApiService.getMatchesList(context);

      if (matchListResponse['data'] is List) {
        return (matchListResponse['data'] as List)
            .map<UserMatchModel>((matchJson) {
          final userData = UserDataModel.fromJson(matchJson);
          return UserMatchModel.fromJson(matchJson, userData);
        }).toList();
      }
    } catch (e) {
      debugPrintCustom('Error loading matches: $e');
    }

    return [];
  }
}
