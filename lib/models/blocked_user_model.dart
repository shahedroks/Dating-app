class BlockedUserModel {
  final int id;
  final int userId;
  final String name;
  final String avatarUrl; // URL to the user's avatar image

  BlockedUserModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.avatarUrl,
  });

  // A factory method to create a list of blocked users
  factory BlockedUserModel.fromJson(Map<String, dynamic> json) {
    // Handle the case where `assets` might be empty or null
    String avatarUrl = '';
    if (json['assets'] != null &&
        json['assets'].isNotEmpty &&
        (json['assets'] as List).isNotEmpty) {
      avatarUrl = json['assets'][0]['url'];
    }

    return BlockedUserModel(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? '',
      name: json['name'] ?? 'Unknown',
      avatarUrl: avatarUrl,
    );
  }
}
