import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class TokenService {
  static Future<String?> getAccessToken(BuildContext context) async {
    final accessToken =
        Provider.of<UserProvider>(context, listen: false).accessToken;
    return (accessToken != null && accessToken.isNotEmpty) ? accessToken : null;
  }

  static Future<bool> verifyToken(BuildContext context) async {
    final accessToken = await getAccessToken(context);

    // Check if the access token exists
    debugPrintCustom('Access token in verifying $accessToken');
    if (accessToken != null && accessToken.isNotEmpty) {
      // Verify token and fetch user profile
      bool isValid = await ApiService.verifyToken(accessToken);
      if (isValid) return true;
    }

    // User is not logged in
    return false;
  }
}
