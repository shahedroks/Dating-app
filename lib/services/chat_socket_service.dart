import 'package:flutter/material.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Stub Socket Service - No actual socket connections for UI-only mode
class ChatSocketService {
  // Connect to the Socket.IO server (stub)
  void connectToServer(BuildContext context) {
    debugPrintCustom('Stub: connectToServer called (no socket connection)');
    // No-op for UI-only mode
  }

  // Join multiple rooms (stub)
  void joinRooms(List<String> rooms) {
    debugPrintCustom('Stub: joinRooms called (no socket call)');
  }

  // Listen for messages from a room (stub)
  void listenForMessages(String room) {
    debugPrintCustom('Stub: listenForMessages called (no socket call)');
  }

  // Send a message to a room (stub)
  void sendMessageToRoom(String room, dynamic message) {
    debugPrintCustom('Stub: sendMessageToRoom called (no socket call)');
  }

  // Disconnect the socket (stub)
  void disconnect() {
    debugPrintCustom('Stub: disconnect called (no socket to disconnect)');
  }
}
