import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/util/helpers/date_utils.dart';

class ConversationRowModel {
  final String name;
  final String message;
  final String imagePath;
  final int msgCount;
  final bool isOnline;
  final String timestamp;
  final DateTime parsedTimestamp;
  final UserDataModel userData;

  ConversationRowModel({
    required this.name,
    required this.message,
    required this.imagePath,
    required this.msgCount,
    required this.isOnline,
    required this.timestamp,
    required this.parsedTimestamp,
    required this.userData,
  });

  factory ConversationRowModel.fromJson(
      Map<String, dynamic> json, UserDataModel userData) {
    // Get 'meta' object and its values safely
    final meta = json['meta'] as Map<String, dynamic>? ?? {};
    final rawTimestamp = meta['createdAt'] as String? ?? '';
    final message = meta['message'] as String? ?? '';

    // Get image path from assets if available
    final assets = json['assets'] as List<dynamic>? ?? [];
    final imagePath = assets.isNotEmpty
        ? assets[0]['url'] as String? ?? ''
        : ''; // Default to empty if no image

    // Parse raw timestamp into DateTime
    final parsedTimestamp = DateTime.tryParse(rawTimestamp) ?? DateTime.now();

    return ConversationRowModel(
      name: json['name'] as String? ?? '',
      message: message,
      imagePath: imagePath,
      msgCount: json['msgCount'] as int? ?? 0,
      isOnline: json['isOnline'] as bool? ?? false,
      timestamp: formatTimestamp(rawTimestamp),
      parsedTimestamp: parsedTimestamp,
      userData: userData,
    );
  }
}
