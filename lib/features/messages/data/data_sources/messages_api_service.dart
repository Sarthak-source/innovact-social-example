import 'dart:convert';
import 'dart:developer';

import 'package:socket_io_client/socket_io_client.dart' as io;

class MessagesSocketRepository {
  final String _serverUrl =
      "http://localhost:3000"; // Replace with your actual server URL
  late io.Socket _socket;

  MessagesSocketRepository() {
    _initializeSocket();
  }

  void _initializeSocket() {
    final options = io.OptionBuilder()
        .setTransports(['websocket']) // Ensure you use WebSocket transport
        .setExtraHeaders({
          'authorization':
              'your_auth_token', // Replace with your authorization token
        })
        .disableAutoConnect() // Disable auto-connect
        .build();

    _socket = io.io(_serverUrl, options);

    _socket.onConnect((_) {
      log('Socket connected');
    });

    _socket.onConnectError((error) {
      log('Socket connect error: $error');
    });

    _socket.on('private_message', (data) {
      // Handle private messages
      log('Private message received: $data');
    });

    _socket.on('typing_status', (data) {
      // Handle typing status updates
      log('Typing status received: $data');
    });

    _socket.on('read_receipt', (data) {
      // Handle read receipt
      log('Read receipt received: $data');
    });

    _socket.on('online_users', (data) {
      // Handle online users
      log('Online users received: $data');
    });

    // Add other event listeners as necessary
  }

  void connect() {
    if (!_socket.connected) {
      _socket.connect();
    }
  }

  void disconnect() {
    _socket.disconnect();
  }

  bool isConnected() {
    return _socket.connected;
  }

  bool onConnectError(void Function(dynamic error) handler) {
    bool hasError = false;
    _socket.onError((error) {
      log('Socket connection error: $error');
      hasError = true; // Set the flag indicating an error occurred
      handler(error); // Optionally, call the provided handler
    });
    return hasError; // Return whether an error occurred
  }

  void sendMessage(int receiverId, String message) {
    _socket.emit(
        'private_message',
        jsonEncode({
          'receiverId': receiverId,
          'message': message,
        }));
  }

  void onPrivateMessage(void Function(dynamic data) callback) {
    _socket.on('private_message', (data) {
      callback(data);
    });
  }

  void sendTypingStatus(int receiverId, bool typing) {
    final typingStatus = {
      'userId': receiverId,
      'typing': typing,
    };

    _socket.emit(
        'typing_status', jsonEncode(typingStatus)); // Emit typing status event
  }

  void markAsRead(int receiverId) {
    final readReceipt = {
      'senderId': receiverId,
    };

    _socket.emit(
        'read_receipt', jsonEncode(readReceipt)); // Emit read receipt event
  }

  void onReadReceiptReceived(void Function(dynamic) listener) {
    _socket.on('read_receipt', (data) {
      listener(data); // Pass the read receipt data
    });
  }

  void onOnlineUsersReceived(void Function(dynamic) listener) {
    _socket.on('online_users', (data) {
      listener(data); // Pass the online users data
    });
  }

  void dispose() {
    _socket.dispose();
  }
}
