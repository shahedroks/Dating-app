import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:tutoke_app/models/environment_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class ChatSocketService {
  late IO.Socket socket;

  // Connect to the Socket.IO server
  void connectToServer(BuildContext context) {
    final token = Provider.of<UserProvider>(context, listen: false).accessToken;

    // Connect to the server
    socket = IO.io(Environment.chatBaseApiUrl, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
      'auth': {
        'token': token, // Send the token or headers here
      },
    });

    // Connect and listen to the connection event
    socket.connect();
    socket.onConnect((_) {
      debugPrintCustom('Connected to the server');
    });

    // Handle disconnection
    socket.onDisconnect((_) {
      debugPrintCustom('Disconnected from the server');
    });
  }

  // Join multiple rooms
  void joinRooms(List<String> rooms) {
    for (var room in rooms) {
      socket.emit('join_room', room);
      debugPrintCustom('Joined room: $room');
    }
  }

  // Listen for messages from a room
  void listenForMessages(String room) {
    socket.on('message_$room', (data) {
      debugPrintCustom('Message from $room: $data');
    });
  }

  // Send a message to a room
  void sendMessageToRoom(String room, dynamic message) {
    socket.emit('message', {
      'room': room,
      'message': message,
    });
    debugPrintCustom('Sent message to $room: $message');
  }

  // Disconnect the socket
  void disconnect() {
    socket.disconnect();
    debugPrintCustom('Disconnected from Socket.IO');
  }
}
