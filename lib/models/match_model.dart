import 'package:tutoke_app/models/user_data_model.dart';

class UserMatchModel {
  final String userId;
  final String name;
  final List<String> imageAssetPaths;
  final bool isOnline;
  final UserDataModel userData;

  UserMatchModel({
    required this.userId,
    required this.name,
    required this.imageAssetPaths,
    this.isOnline = true,
    required this.userData,
  });

  factory UserMatchModel.fromJson(
      Map<dynamic, dynamic> json, UserDataModel userData) {
    final assets = (json['assets'] as List<dynamic>?)
            ?.map((asset) => asset['url'] as String)
            .toList() ??
        [];
    return UserMatchModel(
      imageAssetPaths: assets,
      userId: json['userId'].toString(),
      isOnline: false,
      name: json['name'] ?? 'Unknown',
      userData: userData,
    );
  }
}
