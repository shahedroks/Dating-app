import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class ResponseHandler {
  // Purpose: This method is useful when you only care about whether the request
  // was successful (e.g., checking if the status code is 200).
  // Use Case: When you perform an action where you don't need any data from the
  // response, like a simple POST request where you're just checking if the
  // operation was successful.
  static bool handleResponse(http.Response response) {
    final responseData = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return true;
    } else {
      debugPrintCustom('Failed: ${responseData['message']}');
      return false;
    }
  }

  // Purpose: This method is useful when you need to extract data from the
  // server's response, not just check if the request was successful.
  // Use Case: When you perform a GET request or any other request where the
  // server returns a JSON object that you need to parse and  store in your
  // application state, this method can use in your application.
  static dynamic handleResponseWithData(http.Response response) {
    final responseData = jsonDecode(response.body);
    final statusCode = response.statusCode;

    if (statusCode >= 200 && statusCode < 300) {
      debugPrintCustom('response return ${response.body}');
      return responseData;
    } else if (statusCode >= 400 && statusCode < 500) {
      final errorResponse = responseData;
      final errorMessage = errorResponse['message'] ?? 'Unknown client error';
      debugPrintCustom('Client error: $errorMessage, status: $statusCode');
      throw Exception('Client error: $errorMessage, status: $statusCode');
    } else if (statusCode >= 500) {
      final errorResponse = responseData;
      final errorMessage = errorResponse['message'] ?? 'Unknown server error';
      debugPrintCustom('Server error: $errorMessage, status: $statusCode');
      throw Exception('Server error: $errorMessage, status: $statusCode');
    } else {
      debugPrintCustom('Unexpected error: Status: $statusCode');
      throw Exception('Unexpected error: Status: $statusCode');
    }
  }
}
