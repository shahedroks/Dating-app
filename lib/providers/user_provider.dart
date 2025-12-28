import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/sign_up_method_enum.dart';
import 'package:tutoke_app/models/auth_request_model.dart';
import 'package:tutoke_app/services/secure_storage_service.dart';
import 'package:intl/intl.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/convert_to_string.dart';

class UserProvider with ChangeNotifier {
  final SecureStorageService _secureStorageService = SecureStorageService();

  int? _id;
  String? _name;
  String? _email;
  String? _phone;
  DateTime? _dateOfBirth;
  String? _age;
  String? _gender;
  String? _lookingFor;
  String? _about;
  String? _height;
  String? _religion;
  String? _pet;
  String? _workout;
  String? _drinking;
  String? _smoking;
  List<String>? _languages;
  List<String>? _education;
  List<String>? _interests;
  double? _prefDistance;
  double? _latitude;
  double? _longitude;
  int? _prefAgeMin;
  int? _prefAgeMax;
  String? _idToken;
  SignUpMethod? _service;
  List<File>? _images;
  List<String>? _serverImages;
  String? _accessToken;

  // Getters
  int? get id => _id;
  String? get name => _name;
  String? get email => _email;
  String? get phone => _phone;
  DateTime? get dateOfBirth => _dateOfBirth;
  String? get age => _age;
  String? get gender => _gender;
  String? get lookingFor => _lookingFor;
  String? get about => _about;
  String? get height => _height;
  String? get religion => _religion;
  String? get pet => _pet;
  String? get workout => _workout;
  String? get drinking => _drinking;
  String? get smoking => _smoking;
  List<String>? get languages => _languages;
  List<String>? get education => _education;
  List<String>? get interests => _interests;
  double? get prefDistance => _prefDistance;
  double? get latitude => _latitude;
  double? get longitude => _longitude;
  int? get prefAgeMin => _prefAgeMin;
  int? get prefAgeMax => _prefAgeMax;
  String? get idToken => _idToken;
  SignUpMethod? get service => _service;
  List<File>? get images => _images;
  List<String>? get serverImages => _serverImages;
  String? get accessToken => _accessToken;

  UserProvider() {
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    _id = int.tryParse(await _secureStorageService.readSecureData('id') ?? '');
    _name = await _secureStorageService.readSecureData('name');
    _email = await _secureStorageService.readSecureData('email');
    _phone = await _secureStorageService.readSecureData('phone');
    _dateOfBirth =
        _parseDate(await _secureStorageService.readSecureData('dateOfBirth'));
    _age = await _secureStorageService.readSecureData('age');
    _gender = await _secureStorageService.readSecureData('gender');
    _lookingFor = await _secureStorageService.readSecureData('lookingFor');
    _about = await _secureStorageService.readSecureData('about');
    _height = await _secureStorageService.readSecureData('height');
    _religion = await _secureStorageService.readSecureData('religion');
    _pet = await _secureStorageService.readSecureData('pet');
    _workout = await _secureStorageService.readSecureData('workout');
    _drinking = await _secureStorageService.readSecureData('drinking');
    _smoking = await _secureStorageService.readSecureData('smoking');
    _languages =
        (await _secureStorageService.readSecureData('languages'))?.split(',') ??
            [];
    _education =
        (await _secureStorageService.readSecureData('education'))?.split(',') ??
            [];
    _interests =
        (await _secureStorageService.readSecureData('interests'))?.split(',') ??
            [];
    _prefDistance = double.tryParse(
        await _secureStorageService.readSecureData('prefDistance') ?? '');
    _latitude = double.tryParse(
        await _secureStorageService.readSecureData('latitude') ?? '');
    _longitude = double.tryParse(
        await _secureStorageService.readSecureData('longitude') ?? '');
    _prefAgeMin = int.tryParse(
        await _secureStorageService.readSecureData('prefAgeMin') ?? '');
    _prefAgeMax = int.tryParse(
        await _secureStorageService.readSecureData('prefAgeMax') ?? '');
    _idToken = await _secureStorageService.readSecureData('idToken');
    _service = await _secureStorageService.readSecureEnum(
        'service', SignUpMethod.values);
    _accessToken = await _secureStorageService.readSecureData('accessToken');
    // Load local images
    final images = await _secureStorageService.readSecureData('images');
    if (images != null) {
      _images = images.split(',').map((path) => File(path)).toList();
    }
    // Load server profile images
    final serverImages =
        await _secureStorageService.readSecureData('serverImages');
    if (serverImages != null) {
      _serverImages = serverImages.split(',').toList();
    }

    notifyListeners();
  }

  /// This method is used to load the access token from storage.
  /// It can be used to determine the initial route when the app starts.
  Future<String?> loadAccessToken() async {
    _accessToken = await _secureStorageService.readSecureData('accessToken');
    notifyListeners();
    return _accessToken;
  }

  Future<void> setUser({
    int? id,
    String? name,
    String? email,
    String? phone,
    DateTime? dateOfBirth,
    String? age,
    String? gender,
    String? lookingFor,
    String? about,
    String? height,
    String? religion,
    String? pet,
    String? workout,
    String? drinking,
    String? smoking,
    List<String>? languages,
    List<String>? education,
    List<String>? interests,
    double? prefDistance,
    double? latitude,
    double? longitude,
    int? prefAgeMin,
    int? prefAgeMax,
    String? idToken,
    SignUpMethod? service,
    String? accessToken,
    List<File>? images,
    List<String>? serverImages,
  }) async {
    if (id != null) _id = id;
    if (name != null) _name = name;
    if (email != null) _email = email;
    if (phone != null) _phone = phone;
    if (dateOfBirth != null) _dateOfBirth = dateOfBirth;
    if (age != null) _age = age;
    if (gender != null) _gender = gender;
    if (lookingFor != null) _lookingFor = lookingFor;
    if (about != null) _about = about;
    if (height != null) _height = height;
    if (religion != null) _religion = religion;
    if (pet != null) _pet = pet;
    if (workout != null) _workout = workout;
    if (drinking != null) _drinking = drinking;
    if (smoking != null) _smoking = smoking;
    if (languages != null) _languages = languages;
    if (education != null) _education = education;
    if (interests != null) _interests = interests;
    if (prefDistance != null) _prefDistance = prefDistance;
    if (latitude != null) _latitude = latitude;
    if (longitude != null) _longitude = longitude;
    if (prefAgeMin != null) _prefAgeMin = prefAgeMin;
    if (prefAgeMax != null) _prefAgeMax = prefAgeMax;
    if (idToken != null) _idToken = idToken;
    if (service != null) _service = service;
    if (accessToken != null) _accessToken = accessToken;
    if (images != null) _images = images;
    if (serverImages != null) _serverImages = serverImages;

    await _secureStorageService.writeSecureData('id', _id?.toString() ?? '');
    await _secureStorageService.writeSecureData('name', _name ?? '');
    await _secureStorageService.writeSecureData('email', _email ?? '');
    await _secureStorageService.writeSecureData('phone', _phone ?? '');
    await _secureStorageService.writeSecureData(
        'dateOfBirth', _dateOfBirth?.toIso8601String() ?? '');
    await _secureStorageService.writeSecureData('age', _age ?? '');
    await _secureStorageService.writeSecureData('gender', _gender ?? '');
    await _secureStorageService.writeSecureData(
        'lookingFor', _lookingFor ?? '');
    await _secureStorageService.writeSecureData('about', _about ?? '');
    await _secureStorageService.writeSecureData('height', _height ?? '');
    await _secureStorageService.writeSecureData('religion', _religion ?? '');
    await _secureStorageService.writeSecureData('pet', _pet ?? '');
    await _secureStorageService.writeSecureData('workout', _workout ?? '');
    await _secureStorageService.writeSecureData('drinking', _drinking ?? '');
    await _secureStorageService.writeSecureData('smoking', _smoking ?? '');
    await _secureStorageService.writeSecureData(
        'languages', _languages?.join(',') ?? '');
    await _secureStorageService.writeSecureData(
        'education', _education?.join(',') ?? '');
    await _secureStorageService.writeSecureData(
        'interests', _interests?.join(',') ?? '');
    await _secureStorageService.writeSecureData(
        'prefDistance', _prefDistance?.toString() ?? '');
    await _secureStorageService.writeSecureData(
        'latitude', _latitude?.toString() ?? '');
    await _secureStorageService.writeSecureData(
        'longitude', _longitude?.toString() ?? '');
    await _secureStorageService.writeSecureData(
        'prefAgeMin', _prefAgeMin?.toString() ?? '');
    await _secureStorageService.writeSecureData(
        'prefAgeMax', _prefAgeMax?.toString() ?? '');
    await _secureStorageService.writeSecureData('idToken', _idToken ?? '');
    await _secureStorageService.writeSecureEnum('service', _service);
    await _secureStorageService.writeSecureData(
        'accessToken', _accessToken ?? '');
    // Save images paths for local images
    await _secureStorageService.writeSecureData(
        'images', _images?.map((file) => file.path).join(',') ?? '');
    // Save server images
    await _secureStorageService.writeSecureData(
        'serverImages', _serverImages?.join(',') ?? '');

    notifyListeners();
  }

  Future<void> clearUser() async {
    _id = null;
    _name = null;
    _email = null;
    _phone = null;
    _dateOfBirth = null;
    _gender = null;
    _lookingFor = null;
    _about = null;
    _height = null;
    _religion = null;
    _pet = null;
    _workout = null;
    _drinking = null;
    _smoking = null;
    _languages = null;
    _education = null;
    _interests = null;
    _prefDistance = null;
    _latitude = null;
    _longitude = null;
    _prefAgeMin = null;
    _prefAgeMax = null;
    _idToken = null;
    _service = null;
    _accessToken = null;
    _images = null;
    _serverImages = null;

    await _secureStorageService.deleteSecureData('id');
    await _secureStorageService.deleteSecureData('name');
    await _secureStorageService.deleteSecureData('email');
    await _secureStorageService.deleteSecureData('phone');
    await _secureStorageService.deleteSecureData('dateOfBirth');
    await _secureStorageService.deleteSecureData('age');
    await _secureStorageService.deleteSecureData('gender');
    await _secureStorageService.deleteSecureData('lookingFor');
    await _secureStorageService.deleteSecureData('about');
    await _secureStorageService.deleteSecureData('height');
    await _secureStorageService.deleteSecureData('religion');
    await _secureStorageService.deleteSecureData('pet');
    await _secureStorageService.deleteSecureData('workout');
    await _secureStorageService.deleteSecureData('drinking');
    await _secureStorageService.deleteSecureData('smoking');
    await _secureStorageService.deleteSecureData('languages');
    await _secureStorageService.deleteSecureData('education');
    await _secureStorageService.deleteSecureData('interests');
    await _secureStorageService.deleteSecureData('prefDistance');
    await _secureStorageService.deleteSecureData('latitude');
    await _secureStorageService.deleteSecureData('longitude');
    await _secureStorageService.deleteSecureData('prefAgeMin');
    await _secureStorageService.deleteSecureData('prefAgeMax');
    await _secureStorageService.deleteSecureData('idToken');
    await _secureStorageService.deleteSecureData('service');
    await _secureStorageService.deleteSecureData('accessToken');
    await _secureStorageService.deleteSecureData('images');
    await _secureStorageService.deleteSecureData('serverImages');

    notifyListeners();
  }

  // ================================================================
  // ========================== HELPER/UTIL METHODS =================
  // ================================================================
  void setUserProfile(Map<String, dynamic> data) {
    debugPrintCustom('Starting the in memory saving!');
    final userInfo = data['userInfo'];
    final dateOfBirthString = userInfo['dateOfBirth'];
    debugPrintCustom('user name found ${userInfo['name']}');
    _id = data['id'];
    _name = userInfo['name'] ?? '';
    _email = data['email'] ?? '';
    _phone = userInfo['phone'] ?? '';
    _dateOfBirth =
        dateOfBirthString != null ? DateTime.tryParse(dateOfBirthString) : null;
    _age = userInfo['age'].toString();
    _gender = userInfo['gender'] ?? '';
    _lookingFor = userInfo['lookingFor'] ?? 'Not specified';
    _about = userInfo['about'] ?? '';
    _height = userInfo['height']?.toString();
    _religion = userInfo['religion'] ?? '';
    _pet = userInfo['pet'] ?? '';
    _workout = userInfo['workout'] ?? '';
    _drinking = userInfo['drinking'] ?? '';
    _smoking = userInfo['smoking'] ?? '';
    _languages = (userInfo['languages'] as String?)
            ?.split(',')
            .where((i) => i.isNotEmpty)
            .toList() ??
        [];
    _education = (userInfo['education'] as String?)
            ?.split(',')
            .where((i) => i.isNotEmpty)
            .toList() ??
        [];
    _interests = (userInfo['interests'] as String?)
            ?.split(',')
            .where((i) => i.isNotEmpty)
            .toList() ??
        [];
    _prefDistance = userInfo['prefDistance']?.toDouble() ?? 10.0;
    _latitude = userInfo['latitude']?.toDouble();
    _longitude = userInfo['longitude']?.toDouble();
    _prefAgeMin = userInfo['prefAgeMin']?.toInt();
    _prefAgeMax = userInfo['prefAgeMax']?.toInt();
    _serverImages = (data['assets'] as List<dynamic>?)
            ?.map((asset) => asset['url'] as String)
            .toList() ??
        [];

    // Notify listeners about the change
    notifyListeners();
  }

  void updateProfileFromServer(Map<String, dynamic> data) {
    setUserProfile(data);
    setUser(
      id: _id,
      name: _name,
      email: _email,
      phone: _phone,
      dateOfBirth: _dateOfBirth,
      age: _age,
      gender: _gender,
      lookingFor: _lookingFor,
      about: _about,
      height: _height,
      religion: _religion,
      pet: _pet,
      workout: _workout,
      drinking: _drinking,
      smoking: _smoking,
      languages: _languages,
      education: _education,
      interests: _interests,
      prefDistance: _prefDistance,
      latitude: _latitude,
      longitude: _longitude,
      prefAgeMin: _prefAgeMin,
      prefAgeMax: _prefAgeMax,
      images: _images,
      serverImages: _serverImages,
    );
    notifyListeners();
  }

  void updateFields(dynamic fields, [dynamic value]) {
    if (fields is Map<String, dynamic>) {
      fields.forEach((key, value) {
        _updateField(key, value);
      });
    } else if (fields is String && value != null) {
      _updateField(fields, value);
    } else {
      debugPrintCustom('Invalid input: $fields');
    }
    notifyListeners();
  }

  void _updateField(String key, dynamic value) {
    switch (key) {
      case 'lookingFor':
        _lookingFor = value as String?;
        break;
      case 'about':
        _about = value as String?;
        break;
      case 'name':
        _name = value as String?;
        break;
      case 'phone':
        _phone = value as String?;
        break;
      case 'dateOfBirth':
        if (value is String) {
          try {
            // Parse the string to DateTime before assigning
            _dateOfBirth = DateFormat('yyyy-MM-dd').parse(value);
          } catch (e) {
            debugPrint('Error parsing date: $e');
            _dateOfBirth = null;
          }
        } else if (value is DateTime) {
          _dateOfBirth = value; // Directly assign if already DateTime
        }
        break;
      case 'age':
        _age = value.toString() as String?;
        break;
      case 'gender':
        _gender = value as String?;
        break;
      case 'height':
        _height = value.toString() as String?;
        break;
      case 'religion':
        _religion = value as String?;
        break;
      case 'pet':
        _pet = value as String?;
        break;
      case 'workout':
        _workout = value as String?;
        break;
      case 'drinking':
        _drinking = value as String?;
        break;
      case 'smoking':
        _smoking = value as String?;
        break;
      case 'languages':
        _languages = convertToList(value);
        break;
      case 'education':
        _education = convertToList(value);
        break;
      case 'interests':
        _interests = convertToList(value);
        break;
      case 'prefDistance':
        _prefDistance = value as double?;
        break;
      case 'prefAgeMin':
        _prefAgeMin = value as int?;
        break;
      case 'prefAgeMax':
        _prefAgeMax = value as int?;
        break;
      case 'latitude':
        _latitude = value as double?;
        break;
      case 'longitude':
        _longitude = value as double?;
        break;

      default:
        debugPrintCustom('Unknown field: $key');
        throw ArgumentError('Unknown field in Updated Field: $key');
    }
  }

  Map<String, dynamic> toRegisteringJson() {
    return {
      'name': _name,
      'email': _email,
      'phone': _phone,
      'dateOfBirth': _dateOfBirth?.toIso8601String(),
      'gender': _gender,
      'interests': _interests != null && _interests!.isNotEmpty
          ? _interests!.where((interest) => interest.isNotEmpty).join(',')
          : '', // Ensures no empty strings are joined by removing leading commas
      'prefDistance': _prefDistance?.toStringAsFixed(6),
      'prefAgeMin': _prefAgeMin,
      'prefAgeMax': _prefAgeMax,
      'latitude': _latitude,
      'longitude': _longitude,
      'authRequest':
          AuthRequestModel(service: _service!, idToken: _idToken!).toJson(),
    };
  }

  Map<String, dynamic> toLoginJson() {
    return AuthRequestModel(service: _service!, idToken: _idToken!).toJson();
  }

  Map<String, dynamic> toGoogleLoginJson() {
    return {
      'email': _email,
      'authRequest':
          AuthRequestModel(service: _service!, idToken: _idToken!).toJson(),
    };
  }

  String toCurrentUserJson() {
    return 'hello';
  }

  DateTime? _parseDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;
    try {
      return DateFormat("yyyy-MM-dd").parse(dateStr);
    } catch (e) {
      debugPrintCustom("Error parsing date: $e");
      return null;
    }
  }

  Future<void> addImage(File image) async {
    _images ??= [];
    _images!.add(image);
    await _secureStorageService.writeSecureData(
        'images', _images!.map((file) => file.path).join(','));
    notifyListeners();
  }

  Future<void> setImages(List<File> images) async {
    _images = images;
    await _secureStorageService.writeSecureData(
        'images', _images!.map((file) => file.path).join(','));
    notifyListeners();
  }
}
