import 'package:flutter/material.dart';
import 'package:tutoke_app/models/chat_message_model.dart';
import 'package:tutoke_app/models/conversation_row_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Message Controller - Uses API service with dummy data
class MessageController {
  static Future<List<ChatMessageModel>> fetchMessagesById(
      BuildContext context, String userId, String currentUserId) async {
    try {
      debugPrintCustom('Fetching messages by id $userId');
      final messagesResponse =
          await ApiService.getMessageListById(context, userId);

      List<ChatMessageModel> messages = (messagesResponse['data'] as List)
          .map((json) => ChatMessageModel.fromJson(json, currentUserId))
          .toList();

      debugPrintCustom('Fetched messages data: $messages');
      return messages;
    } catch (e) {
      debugPrintCustom('Error fetching messages: $e');
      return [];
    }
  }

  static Future<List<ConversationRowModel>> fetchConversationList(
      BuildContext context) async {
    try {
      final conversationListResponse =
          await ApiService.getConversationList(context);

      if (conversationListResponse['data'] is List) {
        return (conversationListResponse['data'] as List)
            .map<ConversationRowModel>((convJson) {
          final userData = UserDataModel.fromJson(convJson); // Parse user data
          return ConversationRowModel.fromJson(convJson, userData);
        }).toList();
      }
    } catch (e) {
      debugPrintCustom('Error fetching conversation list: $e');
    }

    return [];
  }
}
