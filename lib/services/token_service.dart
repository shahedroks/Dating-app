import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Stub Token Service - No token verification for UI-only mode
class TokenService {
  static Future<String?> getAccessToken(BuildContext context) async {
    final accessToken =
        Provider.of<UserProvider>(context, listen: false).accessToken;
    return (accessToken != null && accessToken.isNotEmpty) ? accessToken : null;
  }

  static Future<bool> verifyToken(BuildContext context) async {
    debugPrintCustom('Stub: verifyToken called (no API verification)');
    // Always return false for UI-only mode
    return false;
  }
}
