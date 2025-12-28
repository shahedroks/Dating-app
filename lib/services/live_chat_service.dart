import 'package:flutter/material.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'dart:async';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Stub Socket Service - No actual socket connections for UI-only mode
class LiveChatSocketService {
  // Singleton instance
  static final LiveChatSocketService _instance =
      LiveChatSocketService._internal();

  // Private constructor
  LiveChatSocketService._internal();

  // Factory constructor to return the same instance
  factory LiveChatSocketService() {
    return _instance;
  }

  // Stream controller to broadcast messages
  final StreamController<dynamic> _messageController =
      StreamController.broadcast();

  Stream<dynamic> get messagesStream => _messageController.stream;

  // Initialize and connect the socket (stub)
  void initSocket(BuildContext context) {
    debugPrintCustom('Stub: Socket initialization skipped (UI-only mode)');
    // No-op for UI-only mode
  }

  // Send a message (stub)
  void sendMessage(String roomId, String message) {
    debugPrintCustom('Stub: sendMessage called (no socket call)');
  }

  // Send a message to a room (stub)
  void sendMessageToRoom(String room, dynamic message) {
    debugPrintCustom('Stub: sendMessageToRoom called (no socket call)');
  }

  // Join a room (stub)
  void joinRoom(String roomId) {
    debugPrintCustom('Stub: joinRoom called (no socket call)');
  }

  // Listen for messages from a room (stub)
  void listenForMessages(String room) {
    debugPrintCustom('Stub: listenForMessages called (no socket call)');
  }

  void listenUserForMessages(List<UserDataModel> rooms) {
    debugPrintCustom('Stub: listenUserForMessages called (no socket call)');
  }

  // Join multiple rooms (stub)
  void joinRooms(List<String> rooms) {
    debugPrintCustom('Stub: joinRooms called (no socket call)');
  }

  void joinUserRooms(List<UserDataModel> rooms) {
    debugPrintCustom('Stub: joinUserRooms called (no socket call)');
  }

  // Close the socket (stub)
  void disconnect() {
    debugPrintCustom('Stub: disconnect called (no socket to disconnect)');
  }

  // Dispose the stream controller
  void dispose() {
    _messageController.close();
  }
}
