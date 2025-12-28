import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:tutoke_app/models/match_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'dart:async';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/models/environment_model.dart';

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

  IO.Socket? socket;

  // Stream controller to broadcast messages
  final StreamController<dynamic> _messageController =
      StreamController.broadcast();

  Stream<dynamic> get messagesStream => _messageController.stream;

  // Initialize and connect the socket
  void initSocket(BuildContext context) {
    final token = Provider.of<UserProvider>(context, listen: false).accessToken;
    if (socket == null) {
      socket = IO.io(Environment.chatBaseApiUrl, <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': false,
        'auth': {
          'token': token, // Send the token or headers here
        },
        'extraHeaders': {'Authorization': 'Bearer $token'},
      });

      // Connect to the socket
      socket?.connect();

      // Handle connection
      socket?.on('connect', (_) {
        debugPrintCustom('Connected to the chat server');
      });

      // Listen for messages
      socket?.on('message', (data) {
        debugPrintCustom('New message received: $data');
        _messageController.add(data); // Add the message to the stream
      });

      // Handle errors
      socket?.on('error', (error) {
        debugPrintCustom('Socket error: $error');
      });
    }
  }

  // Send a message
  void sendMessage(String roomId, String message) {
    socket?.emit('message', {'roomId': roomId, 'message': message});
  }

  // Send a message to a room
  void sendMessageToRoom(String room, dynamic message) {
    socket?.emit('message', {
      'room': room,
      'message': message,
    });
    debugPrintCustom('Sent message to $room: $message');
  }

  // Join a room
  void joinRoom(String roomId) {
    socket?.emit('join_room', {'roomId': roomId});
  }

  // Listen for messages from a room
  void listenForMessages(String room) {
    socket?.on('message_$room', (data) {
      debugPrintCustom('Message from $room: $data');
      _messageController.add({
        'room': room,
        'data': data,
      });
    });
  }

  void listenUserForMessages(List<UserDataModel> rooms) {
    for (var item in rooms) {
      var room = item.room;
      socket?.on('message_$room', (data) {
        debugPrintCustom('Message from $room: $data');
        _messageController.add({
          'room': room,
          'data': data,
        });
      });
    }
  }

  // Join multiple rooms
  void joinRooms(List<String> rooms) {
    for (var room in rooms) {
      socket?.emit('join_room', room);
      debugPrintCustom('Joined room: $room');
    }
  }


  void joinUserRooms(List<UserDataModel> rooms) {
    for (var room in rooms) {
      // TODO: BUGGY CODE BELOW, FIX
      socket?.emit('join_room', room.room);
      debugPrintCustom('Joined room: ${room.room}');
    }
  }

  // Close the socket
  void disconnect() {
    socket?.disconnect();
    debugPrintCustom('Disconnected from Socket.IO');
  }

  // Dispose the stream controller
  void dispose() {
    _messageController.close();
  }
}
