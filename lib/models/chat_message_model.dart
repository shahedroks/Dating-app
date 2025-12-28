class ChatMessageModel {
  final String messageId;
  final String messageContent;
  final String senderId;
  final String receiverId;
  final String messageType; // e.g., "sender" or "receiver"
  final DateTime timestamp;
  final bool isRead;

  ChatMessageModel({
    required this.messageId,
    required this.messageContent,
    required this.senderId,
    required this.receiverId,
    required this.messageType,
    required this.timestamp,
    this.isRead = false,
  });

  // Factory method to create a ChatMessageModel from JSON
  factory ChatMessageModel.fromJson(
      Map<String, dynamic> json, String currentUserId) {
    return ChatMessageModel(
      messageId: json['id'].toString(),
      messageContent: json['message'],
      senderId: json['userId'].toString(),
      receiverId: json['toUserId'].toString(),
      messageType:
          json['userId'].toString() != currentUserId ? 'receiver' : 'sender',
      timestamp: DateTime.parse(json['createdAt']),
      isRead: json['isRead'] ?? false,
    );
  }

  // Method to convert ChatMessageModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'messageId': messageId,
      'messageContent': messageContent,
      'senderId': senderId,
      'receiverId': receiverId,
      'messageType': messageType,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
    };
  }
}
