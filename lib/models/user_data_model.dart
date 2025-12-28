import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/util/helpers/list_to_string.dart';

class UserDataModel {
  final int id;
  final String name;
  final String age;
  final String gender;
  final List<String> imageAssetPaths;
  final String city;
  final String distance;
  final String lookingFor;
  final String about;
  final String height;
  final String religion;
  final String pet;
  final String workout;
  final String drinking;
  final String smoking;
  final Map<String, String> languageChips;
  final Map<String, String> educationChips;
  final Map<String, String> interestChips;
  final String? room;

  UserDataModel({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.imageAssetPaths,
    required this.city,
    required this.distance,
    required this.lookingFor,
    required this.about,
    required this.height,
    required this.religion,
    required this.pet,
    required this.workout,
    required this.drinking,
    required this.smoking,
    required this.languageChips,
    required this.educationChips,
    required this.interestChips,
    this.room,
  });

  @override
  String toString() {
    return 'UserData(id: $id, name: $name, age: $age, gender: $gender, imageAssetPaths: $imageAssetPaths, '
        'city: $city, distance: $distance, lookingFor: $lookingFor, '
        'about: $about, height: $height, religion: $religion, pet: $pet, workout: $workout, drinking: $drinking, smoking: $smoking,'
        'languageChips: $languageChips, educationChips: $educationChips,educationChips: $educationChips, '
        'interestChips: $interestChips,room: $room,)';
  }

  // Factory constructor to create a UserDataModel from JSON data where data is inside "userInfo"
  factory UserDataModel.fromJsonWithUserInfo(Map<String, dynamic> json) {
    final userInfo = json['userInfo'] ?? {};

    return UserDataModel(
      id: userInfo['userId'] ?? 0,
      name: userInfo['name'] ?? '',
      age: _calculateAge(userInfo['dateOfBirth'] ?? ''),
      gender: userInfo['gender'] ?? '',
      imageAssetPaths: _parseImageAssetPaths(json['assets']),
      city: '',
      distance: '',
      lookingFor: userInfo['lookingFor'] ?? '',
      about: userInfo['about'] ?? '',
      height: userInfo['height'].toString(),
      religion: userInfo['religion'] ?? '',
      pet: userInfo['pet'] ?? '',
      workout: userInfo['workout'] ?? '',
      drinking: userInfo['drinking'] ?? '',
      smoking: userInfo['smoking'] ?? '',
      languageChips: parseChipsFromList(userInfo['languages']),
      educationChips: parseChipsFromList(userInfo['education']),
      interestChips: parseChipsFromList(userInfo['interests']),
      room: userInfo['room'] ?? '',
    );
  }

  // Factory constructor to create a UserDataModel from JSON data directly
  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      id: json['userId'] ?? 0,
      name: json['name'] ?? 'Unknown',
      age: _calculateAge(json['dateOfBirth'] ?? ''),
      gender: json['gender'] ?? '',
      imageAssetPaths: _parseImageAssetPaths(json['assets']),
      city: '',
      distance: '',
      lookingFor: json['lookingFor'] ?? '',
      about: json['about'] ?? '',
      height: json['height'].toString(),
      religion: json['religion'] ?? '',
      pet: json['pet'] ?? '',
      workout: json['workout'] ?? '',
      drinking: json['drinking'] ?? '',
      smoking: json['smoking'] ?? '',
      languageChips: parseChipsFromList(json['languages']),
      educationChips: parseChipsFromList(json['education']),
      interestChips: parseChipsFromList(json['interests']),
      room: json['room'] ?? '',
    );
  }

  factory UserDataModel.fromUserProvider(UserProvider userProvider) {
    return UserDataModel(
      id: userProvider.id ?? 0,
      name: userProvider.name ?? 'Unknown',
      age: userProvider.age ?? '18+',
      gender: userProvider.gender ?? 'Prefer not to say',
      imageAssetPaths: userProvider.serverImages ?? [],
      city: 'Boston', // TODO:Handle if you need city information
      distance: '1 km', // TODO:Handle if you need distance information
      lookingFor: userProvider.lookingFor ?? '',
      about: userProvider.about ?? '',
      height: userProvider.height ?? '',
      religion: userProvider.religion ?? '',
      pet: userProvider.pet ?? '',
      workout: userProvider.workout ?? '',
      drinking: userProvider.drinking ?? '',
      smoking: userProvider.smoking ?? '',
      languageChips: parseChipsFromList(listToString(userProvider.languages)),
      educationChips: parseChipsFromList(listToString(userProvider.education)),
      interestChips: parseChipsFromList(listToString(userProvider.interests)),
    );
  }

  // Define the empty() method
  factory UserDataModel.empty() {
    return UserDataModel(
      id: 0,
      name: '',
      age: '',
      gender: '',
      imageAssetPaths: [],
      city: '',
      distance: '',
      lookingFor: '',
      about: '',
      height: '',
      religion: '',
      pet: '',
      workout: '',
      drinking: '',
      smoking: '',
      languageChips: {},
      educationChips: {},
      interestChips: {},
    );
  }

  // Method to create a mock instance
  static UserDataModel mock({
    required int id,
    required String name,
    required List<String> imageAssetPaths,
  }) {
    return UserDataModel(
      id: id,
      name: name,
      age: "25", // Mocked age
      gender: "Female", // Mocked gender
      imageAssetPaths: imageAssetPaths,
      city: "Dar es Salaam",
      distance: "5 km",
      lookingFor: "Friendship",
      about: "Outgoing, love traveling and meeting new people.",
      height: "5'6\"",
      religion: "Christian",
      pet: "Dog lover",
      workout: "Often",
      drinking: "Socially",
      smoking: "No",
      languageChips: {"English": "Fluent", "Swahili": "Fluent"},
      educationChips: {"University": "Completed"},
      interestChips: {"Photography": "Hobby", "Music": "Passion"},
      room: null,
    );
  }

  // =============================================================
  // ================== UTILS/HELPERS ============================
  // =============================================================
  static List<String> _parseImageAssetPaths(List<dynamic>? assets) {
    if (assets == null) {
      return [];
    }

    return assets.map((asset) {
      final assetMap = asset as Map<String, dynamic>;
      return assetMap['url'] as String;
    }).toList();
  }

  static String _calculateAge(String dateOfBirth) {
    if (dateOfBirth.isEmpty) return '';
    final dob = DateTime.parse(dateOfBirth);
    final now = DateTime.now();
    final age = now.year - dob.year;
    return age.toString();
  }

  static Map<String, String> parseChipsFromList(String? data) {
    if (data == null || data.isEmpty) {
      return {};
    }

    // Remove leading/trailing whitespace and any leading commas
    data = data.trim().replaceFirst(RegExp(r'^,+'), '');

    final List<String> items = data.split(',');
    final Map<String, String> chipMap = {};

    for (String item in items) {
      item = item.trim(); // Trim any extra spaces around each item
      if (item.isEmpty) {
        continue; // Skip empty items
      }

      // Assign SVG paths based on the label
      if (item == 'Male' || item == 'Female') {
        chipMap[item] = 'assets/svgs/gender.svg';
      } else if (item == 'English' || item == 'Swahili') {
        chipMap[item] = 'assets/svgs/language.svg';
      } else if (item == 'High School' || item == 'Bachelors') {
        chipMap[item] = 'assets/svgs/education.svg';
      } else if (item == 'Sports' || item == 'Music') {
        chipMap[item] = 'assets/svgs/interest.svg';
      } else if (item == 'Non-smoker' || item == 'Alcohol occasionally') {
        chipMap[item] = 'assets/svgs/lifestyle.svg';
      } else {
        chipMap[item] =
            'assets/svgs/default.svg'; // Default SVG if none matches
      }
    }

    return chipMap;
  }
}
