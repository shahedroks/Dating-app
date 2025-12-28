import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:provider/provider.dart';
import 'package:path/path.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/models/environment_model.dart';
import 'package:tutoke_app/models/swiper_candidate_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/http_client.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/response_handler.dart';

class ApiService {
  // ================================================================
  // ========================== PUBLIC METHODS ======================
  // ================================================================

  // ################################################################
  // ############## USER AUTHENTICATION AND REGISTRATION ############
  // ################################################################

  static Future<void> sendRegistrationData(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final user = userProvider.toRegisteringJson();
    debugPrintCustom('About to be registered user $user');
    try {
      final registrationFuture = HttpClient.post(
        '/auth/register',
        user,
      );
      final locationFuture = sendLocationData(context);
      final List<http.Response> responses = await Future.wait<http.Response>([
        registrationFuture,
        locationFuture,
      ]);
      final registrationResponse = responses[0];
      final locationResponse = responses[1];
      // Handle registration response
      final registrationData =
          ResponseHandler.handleResponseWithData(registrationResponse);
      debugPrintCustom('User registered successfully $registrationData');
      // Handle location response
      final locationData =
          ResponseHandler.handleResponseWithData(locationResponse);
      debugPrintCustom('Location updated successfully $locationData');
    } catch (error) {
      // The error handling here will automatically capture and throw exceptions
      debugPrintCustom('An error occurred: $error');
      rethrow; // Rethrow the error to ensure it can be handled by upstream code
    }
  }

  static Future<bool> sendAuthData(BuildContext context) async {
    final googleCredentials =
        Provider.of<UserProvider>(context, listen: false).toGoogleLoginJson();
    debugPrintCustom('Starting Auth with $googleCredentials');
    final response =
        await _sendData(context, '/auth/register', googleCredentials);
    debugPrintCustom('SendAuthData Response is: ${response?.body}');
    if (!context.mounted) return false;
    return _processResponse(context, response);
  }

  static Future<bool> sendLoginData(BuildContext context) async {
    final userCredentials =
        Provider.of<UserProvider>(context, listen: false).toLoginJson();
    debugPrintCustom('Starting Login with $userCredentials');
    final response = await _sendData(context, '/auth/login', userCredentials);
    debugPrintCustom('SendLoginData Response is: ${response?.body}');
    if (!context.mounted) return false;
    return _processResponse(context, response);
  }

  static Future<bool> verifyToken(String token) async {
    try {
      // Implementing the token verification logic here
      // TODO: make a network request to verify the token with the backend
      // Return true if token is valid and False otherwise
      debugPrintCustom('Returned true from verify token');
      return true; // placeholder implementation
    } catch (e) {
      return false;
    }
  }

  // ################################################################
  // ########################## LOCATION SERVICES ###################
  // ################################################################
  static Future<http.Response> sendLocationData(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final latitude = userProvider.latitude;
    final longitude = userProvider.longitude;
    if (latitude != null && longitude != null) {
      final response = await HttpClient.authenticatedPost(
        context,
        '/profile/location/update',
        {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      return response;
    }
    return Future.value(http.Response('No location data', 400));
  }

  // ######################################################################
  // ########################## PROFILE MANAGEMENT ########################
  // ######################################################################
  static Future<Map<String, dynamic>?> fetchCurrentUserData(
      BuildContext context) async {
    try {
      final response = await HttpClient.authenticatedGet(
        context,
        '/profile',
      );
      final data = ResponseHandler.handleResponseWithData(response);
      return data;
    } catch (error) {
      debugPrintCustom('Failed to load profile. Error: $error');
      return null;
    }
  }

  static Future<List<UserDataModel>> fetchProfileById(
      BuildContext context, String userId) async {
    try {
      final response = await HttpClient.authenticatedGet(
        context,
        '/profile/$userId',
      );

      final responseBody =
          await ResponseHandler.handleResponseWithData(response)
              as Map<String, dynamic>;
      debugPrintCustom(
          'Fetch profile by id body returned from handler $responseBody');
      return processProfileData(responseBody);
    } catch (e) {
      debugPrintCustom('Failed to load User with id $userId: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>?> updateCurrentUserProfile(
      BuildContext context, dynamic data) async {
    // Receives the data from the user update controller
    // can update the name, phoneNumber, doB, prefDistance, gender, interests,
    // prefAgeMin, prefAgeMax, about,  lookingFor, height, religion, workout,
    // pet, drinking, smoking, languages, education and interests,

    // N/B: The user location i.e latitude, longitude will be updated via the
    //      endpoint profile/location/update..
    debugPrintCustom('Update profile Api service called');
    try {
      final res = await HttpClient.authenticatedPost(
        context,
        '/profile/update',
        data,
      );
      return ResponseHandler.handleResponseWithData(res);
    } catch (e) {
      debugPrintCustom('Exception caught in updateCurrentUserProfile: $e');
      rethrow;
    }
  }

  static Future<http.Response> uploadProfileImages(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final images = userProvider.images;
    final accessToken = userProvider
        .accessToken; // Assuming you have an accessToken in your userProvider
    debugPrintCustom('access token is $accessToken');
    if (images == null || images.isEmpty) {
      throw Exception('No images to upload');
    }

    if (accessToken == null) {
      throw Exception('Access token is missing');
    }

    var uri = Uri.parse('${Environment.baseApiUrl}/auth/assets');
    var request = http.MultipartRequest('POST', uri);

    // add the access token and the content type to the request headers
    request.headers['Authorization'] = 'Bearer $accessToken';
    request.headers['Content-Type'] = 'multipart/form-data';

    for (var image in images) {
      var stream = http.ByteStream(image.openRead());
      var length = await image.length();

      // Get the MIME type based on the file extension
      var mimeType = lookupMimeType(image.path);
      var contentType = mimeType != null ? MediaType.parse(mimeType) : null;

      var multipartFile = http.MultipartFile(
        'files',
        stream,
        length,
        filename: basename(image.path),
        contentType: contentType,
      );
      request.files.add(multipartFile);
    }

    debugPrintCustom(
        'Request to be sent with files: ${request.files.map((file) => file.filename).toList()}');

    var response = await request.send();

    if (response.statusCode == 200) {
      debugPrintCustom('Upload successful');
      return await http.Response.fromStream(response);
    } else {
      debugPrintCustom('Upload failed with status: ${response.statusCode}');
      throw Exception('Failed to upload images');
    }
  }

  static Future<bool> deleteCurrentUserProfile(BuildContext context) async {
    try {
      final response =
          await HttpClient.authenticatedDelete(context, "/profile/delete");
      if (response.statusCode == 200) {
        return true;
      } else {
        debugPrintCustom('Failed to delete profile. ${response.body}');
        return false;
      }
    } catch (e) {
      debugPrintCustom('Failed to delete profile. $e');
      return false;
    }
  }

  // ###################################################################
  // ########################## FEED MANAGEMENT ########################
  // ###################################################################
  static Future<List<UserDataModel>> fetchFeeds(BuildContext context) async {
    final response = await HttpClient.authenticatedGet(
      context,
      '/home/feeds',
    );
    debugPrintCustom('Feed Response is ${response.body}');
    if (response.statusCode == 200) {
      // Parse the JSON response into a map
      final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
      return processFeeds(responseBody);
    } else {
      // Handle errors or throw an exception
      debugPrintCustom('Failed to load feeds. ${response.body}');
      throw Exception('Failed to load feeds');
    }
  }

  static Future<List<UserDataModel>> fetchLikedByUsers(
      BuildContext context) async {
    final response = await HttpClient.authenticatedGet(
      context,
      '/profile/swipe/pendings',
    );

    debugPrintCustom('Fetched Liked By users is ${response.body}');
    if (response.statusCode == 200) {
      final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
      return processFeeds(responseBody);
    } else {
      // Handle errors or throw an exception
      debugPrintCustom('Failed to load liked by users. ${response.body}');
      throw Exception('Failed to load liked by users');
    }
  }

  // ########################## PREFERENCES MANAGEMENT #################
  // ########################## MATCHING MANAGEMENT ####################
  /// Swipe a user in the given [context].
  /// This will send a POST request to the server with the user's ID
  /// and the type of swipe (like/dislike).
  /// The result of the request is not handled here, it is up to th e caller
  /// to handle the response.
  static Future swipeUser(BuildContext context, swipeData) async {
    /// This endpoint is used to send a swipe request to the server.
    /// The request is sent as a POST request with the user's ID as the request body.
    ///
    /// The server will then process the request and send a response back to the client.
    /// The response will contain information about the swipe, such as whether the swipe
    /// was successful and if the user was matched with someone.
    ///
    /// If the user is not authenticated, this function will throw an exception.
    debugPrintCustom('currently on function swipe user');
    try {
      final response =
          await HttpClient.authenticatedPost(context, '/home/swipe', swipeData);
      debugPrintCustom('Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data Swipe user $responseData');
      if (responseData != null) {
        return responseData;
      }
    } catch (e) {
      debugPrintCustom('Failed to swipe: $e');
      rethrow;
    }
  }

  static Future getMatchesList(BuildContext context) async {
    try {
      // This endpoint is used to retrieve a list of matched users from the server.
      debugPrintCustom('Currently on function get match list');

      final response =
          await HttpClient.authenticatedGet(context, '/profile/swipe/matches');
      debugPrintCustom('Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response matches list $responseData');
      if (responseData != null) {
        return responseData;
      }
    } catch (e) {
      debugPrintCustom('Failed to get matches list: $e');
      rethrow;
    }
  }

  static Future unmatchUser(BuildContext context, unmatchData) async {
    try {
      debugPrintCustom('Currently on unmatch user function');
      debugPrintCustom('unmatch $unmatchData');

      final response = await HttpClient.authenticatedPut(
          context, '/profile/swipe/action', unmatchData);
      debugPrintCustom('Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data Unmatch user $responseData');
      if (responseData != null) {
        return responseData;
      }
    } catch (e) {
      debugPrintCustom('Failed to unmatch user: $e');
      rethrow;
    }
  }

  // ########################## MESSAGING ##############################
  static Future getMessageListById(BuildContext context, String userId) async {
    try {
      final response = await HttpClient.authenticatedGet(
        context,
        '/profile/chat/$userId',
      );
      debugPrintCustom(
          'Message List by id: Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data $responseData');
      if (responseData != null) {
        return responseData;
      }
    } catch (e) {
      debugPrintCustom('Failed to get message list: $e');
      rethrow;
    }
  }

  static Future getConversationList(BuildContext context) async {
    try {
      final response = await HttpClient.authenticatedGet(
        context,
        '/profile/chats',
      );
      debugPrintCustom(
          'Conversation List: Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data $responseData');
      if (responseData != null) {
        return responseData;
      }
    } catch (e) {
      debugPrintCustom('Failed to get conversation list: $e');
      rethrow;
    }
  }

  // ########################## NOTIFICATIONS ##########################
  // ########################## SUBSCRIPTION MANAGEMENT ################
  // ########################## REPORT AND BLOCKING ####################
  // Block a user due to specific reason
  static Future reportUser(BuildContext context, userReportedData) async {
    try {
      final response = await HttpClient.authenticatedPost(
          context, '/profile/user/report', userReportedData);
      debugPrintCustom('Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data Report user $responseData');
      if (responseData != null) {
        return responseData;
      }
    } catch (e) {
      debugPrintCustom('Failed to report user: $e');
      rethrow;
    }
  }

  // Retrieve a list of blocked users list from the server.
  static Future blockUserList(BuildContext context) async {
    try {
      final response = await HttpClient.authenticatedGet(
        context,
        '/profile/swipe/blocked',
      );
      debugPrintCustom('Status response is ${response.statusCode}');
      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data Block user $responseData');
      if (responseData != null) {
        return responseData;
      } else {
        return null;
      }
    } catch (e) {
      debugPrintCustom('Failed to get a list of blocked users');
      rethrow;
    }
  }

  // Block the user in the given [context] from the match or feed lists.
  // This will send a PUT request to the server with the user's ID and status
  // either to block or unblock.
  // Example: PUT {"status":"ACTIVE|BLOCK",userId:1}
  static Future blockUserStatus(BuildContext context, blockData) async {
    try {
      final response = await HttpClient.authenticatedPut(
          context, '/profile/swipe/status', blockData);
      debugPrintCustom('Status response is ${response.statusCode}');

      final responseData =
          await ResponseHandler.handleResponseWithData(response);
      debugPrintCustom('Response Data Block user $responseData');
      if (responseData != null) {
        return responseData;
      } else {
        return null;
      }
    } catch (e) {
      debugPrintCustom('Failed to block user');
      rethrow;
    }
  }
  // ===================================================================
  // ========================== PRIVATE METHODS ========================
  // ===================================================================

  static Future<http.Response?> _sendData(BuildContext context,
      String urlSegment, Map<String, dynamic> data) async {
    debugPrintCustom('Sending data to server $data');

    try {
      final response = await HttpClient.post(
        urlSegment,
        data,
      );
      if (!context.mounted) return null;
      return response;
    } catch (error) {
      debugPrintCustom('Failed to send auth data: $error');
      return null;
    }
  }

  static bool _processResponse(BuildContext context, http.Response? response) {
    if (response == null) {
      debugPrintCustom('Response is null');
      return false;
    }

    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final responseData = jsonDecode(response.body);
    debugPrintCustom('Retrieved data $responseData');

    if (response.statusCode == 200) {
      if (responseData != null && responseData['data'] != null) {
        final data = responseData['data'];
        final id = data['id'];
        final email = data['email'];
        final accessToken = responseData['accessToken'];

        if (id != null && email != null && accessToken != null) {
          userProvider.setUser(
            id: id,
            email: email,
            accessToken: accessToken,
          );
          return true; // success
        } else {
          throw 'Invalid login data: Missing required fields';
        }
      } else {
        debugPrintCustom('Unsuccessful login: ${responseData['message']}');
        return false;
      }
    } else {
      debugPrintCustom('Failed to auth user ${response.statusCode}');
      return false;
    }
  }

  static List<SwipeCandidateModel> processCandidateFeeds(
      Map<String, dynamic> responseBody) {
    // Extract the list of feeds from the 'data' key
    final feeds = responseBody['data'] as List<dynamic>?;
    if (feeds == null) {
      debugPrintCustom('No feeds found in response.');
      return [];
    }

    // Map each feed to a SwipeCandidateModel instance
    final candidates = feeds.map((feed) {
      final candidate =
          SwipeCandidateModel.fromJson(feed as Map<String, dynamic>);
      debugPrintCustom('Processed candidate: $candidate');
      return candidate;
    }).toList();

    debugPrintCustom('Feeds processed successfully: $candidates');
    return candidates;
  }

  static List<UserDataModel> processFeeds(Map<String, dynamic> responseBody) {
    final data = responseBody['data'];

    if (data == null || data is! List) {
      debugPrintCustom('No liked by users found or unexpected data format');
      return [];
    }

    // Map each element in the list to a UserDataModel and return the list
    return data
        .map<UserDataModel>((userJson) =>
            UserDataModel.fromJson(userJson as Map<String, dynamic>))
        .toList();
  }

  static List<UserDataModel> processProfileData(
      Map<String, dynamic> responseBody) {
    final data = responseBody['data'];
    if (data == null) {
      debugPrintCustom('No profile found in the response');
      return [];
    }

    // Since the response seems to indicate a single user profile,
    // we'll just create a list with one element
    final user = UserDataModel.fromJsonWithUserInfo(data);
    return [user];
  }
}
