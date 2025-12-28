import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:tutoke_app/controllers/auth_controller.dart';
import 'package:tutoke_app/models/environment_model.dart';
import 'package:tutoke_app/services/token_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/network_util.dart';

class HttpClient {
  // Check for internet connection
  static Future<bool> _checkInternetConnection() async {
    bool isConnected = await NetworkUtil.checkInternetConnectivity();
    if (!isConnected) {
      Fluttertoast.showToast(
        msg:
            'No internet connection. Please check your internet connection and try again!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black,
        fontSize: 16,
      );
    }
    return isConnected;
  }

  // POST request handler
  static Future<http.Response> post(
      String urlSegment, Map<String, dynamic> data) async {
    if (await _checkInternetConnection()) {
      try {
        final response = await http.post(
          Uri.parse('${Environment.baseApiUrl}$urlSegment'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        );
        return response;
      } catch (error) {
        debugPrintCustom('Error during POST request: $error');
        return http.Response('Error occurred: $error', 500);
      }
    }
    return http.Response('No internet connection', 408);
  }

  // GET request handler
  static Future<http.Response?> get(String urlSegment) async {
    if (await _checkInternetConnection()) {
      try {
        final response = await http.get(
          Uri.parse('${Environment.baseApiUrl}$urlSegment'),
          headers: {'Content-Type': 'application/json'},
        );
        return response;
      } catch (error) {
        debugPrintCustom('Error during GET request: $error');
        return http.Response('Error occurred: $error', 500);
      }
    }
    return http.Response('No internet connection', 408);
  }

  // PUT request handler
  static Future<http.Response> put(
      String urlSegment, Map<String, dynamic> data) async {
    if (await _checkInternetConnection()) {
      try {
        final response = await http.put(
          Uri.parse('${Environment.baseApiUrl}$urlSegment'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        );
        return response;
      } catch (error) {
        debugPrintCustom('Error during PUT request: $error');
        return http.Response('Error occurred: $error', 500);
      }
    }
    return http.Response('No internet connection', 408);
  }

  // Authenticated POST request
  static Future<http.Response> authenticatedPost(BuildContext context,
      String urlSegment, Map<String, dynamic> data) async {
    if (await _checkInternetConnection()) {
      if (context.mounted) {
        try {
          final String? accessToken =
              await TokenService.getAccessToken(context);
          if (accessToken != null) {
            final response = await http.post(
              Uri.parse('${Environment.baseApiUrl}$urlSegment'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $accessToken',
              },
              body: jsonEncode(data),
            );
            return response;
          } else {
            Fluttertoast.showToast(
              msg: 'Access Denied. Please log in again!',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.black,
              fontSize: 16,
            );
            await AuthController().handleGoogleSignOut(context);
          }
        } catch (error) {
          debugPrintCustom('Error during authenticated POST request: $error');
          return http.Response('Error occurred: $error', 500);
        }
      }
    }
    return http.Response('No internet connection', 408);
  }

  // Authenticated GET request
  static Future<http.Response> authenticatedGet(
      BuildContext context, String urlSegment) async {
    if (await _checkInternetConnection()) {
      if (context.mounted) {
        try {
          final String? accessToken =
              await TokenService.getAccessToken(context);
          if (accessToken != null) {
            final response = await http.get(
              Uri.parse('${Environment.baseApiUrl}$urlSegment'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $accessToken',
              },
            );
            return response;
          } else {
            debugPrintCustom('Logging you out, no access Token');
            Fluttertoast.showToast(
              msg: 'Access Denied. Please log in again!',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.black,
              fontSize: 16,
            );
            await AuthController().handleGoogleSignOut(context);
          }
        } catch (error) {
          debugPrintCustom('Error during authenticated GET request: $error');
          return http.Response('Error occurred: $error', 500);
        }
      }
    }
    return http.Response('No internet connection', 408);
  }

  // Authenticated PUT request
  static Future<http.Response> authenticatedPut(BuildContext context,
      String urlSegment, Map<String, dynamic> data) async {
    if (await _checkInternetConnection()) {
      if (context.mounted) {
        try {
          final String? accessToken =
              await TokenService.getAccessToken(context);
          if (accessToken != null) {
            final response = await http.put(
              Uri.parse('${Environment.baseApiUrl}$urlSegment'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $accessToken',
              },
              body: jsonEncode(data),
            );
            return response;
          } else {
            Fluttertoast.showToast(
              msg: 'Access Denied. Please log in again!',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.black,
              fontSize: 16,
            );
            await AuthController().handleGoogleSignOut(context);
          }
        } catch (error) {
          debugPrintCustom('Error during authenticated PUT request: $error');
          return http.Response('Error occurred: $error', 500);
        }
      }
    }
    return http.Response('No internet connection', 408);
  }

  static Future<http.Response> authenticatedDelete(
      BuildContext context, String urlSegment,
      {Map<String, dynamic>? data}) async {
    if (await _checkInternetConnection()) {
      if (context.mounted) {
        try {
          final String? accessToken =
              await TokenService.getAccessToken(context);
          if (accessToken != null) {
            final response = await http.delete(
              Uri.parse('${Environment.baseApiUrl}$urlSegment'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $accessToken',
              },
              body: data != null
                  ? jsonEncode(data)
                  : null, // Include body if data is provided
            );
            return response;
          } else {
            Fluttertoast.showToast(
              msg: 'Access Denied. Please log in again!',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.black,
              fontSize: 16,
            );
            await AuthController().handleGoogleSignOut(context);
          }
        } catch (error) {
          debugPrintCustom('Error during authenticated DELETE request: $error');
          return http.Response('Error occurred: $error', 500);
        }
      }
    }
    return http.Response('No internet connection', 408);
  }

}
