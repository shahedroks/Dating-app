import 'package:flutter/material.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Stub HTTP Client - All methods return null for UI-only mode
class HttpClient {
  // POST request handler
  static Future<dynamic> post(
      String urlSegment, Map<String, dynamic> data) async {
    debugPrintCustom('Stub: HttpClient.post called (no API call)');
    return null;
  }

  // GET request handler
  static Future<dynamic> get(String urlSegment) async {
    debugPrintCustom('Stub: HttpClient.get called (no API call)');
    return null;
  }

  // PUT request handler
  static Future<dynamic> put(
      String urlSegment, Map<String, dynamic> data) async {
    debugPrintCustom('Stub: HttpClient.put called (no API call)');
    return null;
  }

  // Authenticated POST request
  static Future<dynamic> authenticatedPost(BuildContext context,
      String urlSegment, Map<String, dynamic> data) async {
    debugPrintCustom('Stub: HttpClient.authenticatedPost called (no API call)');
    return null;
  }

  // Authenticated GET request
  static Future<dynamic> authenticatedGet(
      BuildContext context, String urlSegment) async {
    debugPrintCustom('Stub: HttpClient.authenticatedGet called (no API call)');
    return null;
  }

  // Authenticated PUT request
  static Future<dynamic> authenticatedPut(BuildContext context,
      String urlSegment, Map<String, dynamic> data) async {
    debugPrintCustom('Stub: HttpClient.authenticatedPut called (no API call)');
    return null;
  }

  // Authenticated DELETE request
  static Future<dynamic> authenticatedDelete(BuildContext context,
      String urlSegment, {Map<String, dynamic>? data}) async {
    debugPrintCustom('Stub: HttpClient.authenticatedDelete called (no API call)');
    return null;
  }
}
