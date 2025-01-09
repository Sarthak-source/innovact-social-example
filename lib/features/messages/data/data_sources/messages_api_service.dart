import 'dart:convert';
import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class MessagesSocketRepository {
  final DioClient dioClient;
  final io.Socket socket; // Inject the socket instance

  //final String _serverUrl = "http://api.inovact.in:3002/";

  MessagesSocketRepository(this.dioClient, this.socket) {
    connect(); // Automatically connect after the socket is initialized

    getPrivateMessages(2538);
  }

  void connect() {
    if (!socket.connected) {
      socket.connect(); // Use the injected socket
      log('Socket connected');
    }
  }

  void disconnect() {
    socket.disconnect();
  }

  bool isConnected() {
    return socket.connected;
  }

  void onConnectError(void Function(dynamic error) handler) {
    socket.onError((error) {
      log('Socket connection error: $error');
      handler(error);
    });
  }

  void sendMessage(int receiverId, String message) {
    socket.emit(
        'private_message',
        jsonEncode({
          'receiverId': receiverId,
          'message': message,
        }));
  }

  void onPrivateMessage(void Function(dynamic data) callback) {
    socket.on('private_message', (data) {
      callback(data);
    });
  }

  void sendTypingStatus(int receiverId, bool typing) {
    final typingStatus = {
      'userId': receiverId,
      'typing': typing,
    };

    socket.emit('typing_status', jsonEncode(typingStatus));
  }

  void markAsRead(int receiverId) {
    final readReceipt = {
      'senderId': receiverId,
    };

    socket.emit('read_receipt', jsonEncode(readReceipt));
  }

  void onReadReceiptReceived(void Function(dynamic) listener) {
    socket.on('read_receipt', (data) {
      listener(data);
    });
  }

  void onOnlineUsersReceived(void Function(dynamic) listener) {
    socket.on('online_users', (data) {
      listener(data);
    });
  }

  void dispose() {
    socket.dispose();
  }

  getMessageUsers() async {
    try {
      final response = await dioClient.get(ApiEndpoints.messagingUsers);
      if (response.statusCode == 200) {
        log("Messages ${response.data.toString()}");
        return response.data;
      } else {
        throw Exception('Failed to load connection statistics');
      }
    } catch (e) {
      throw Exception('Error fetching connection statistics: $e');
    }
  }

  Future<List<dynamic>> getPrivateMessages(int userId) async {
    try {
      final response = await dioClient.get(
        ApiEndpoints.privateMessages(userId),
      );

      if (response.statusCode == 200) {
        log("Private Messages: ${response.data.toString()}");

        // Extract the `data` key and ensure it is a list
        final responseData = response.data;
        if (responseData is Map<String, dynamic> &&
            responseData['data'] is List) {
          return responseData['data'] as List<dynamic>;
        } else {
          throw Exception('Unexpected response format: ${response.data}');
        }
      } else {
        throw Exception('Failed to load private messages');
      }
    } catch (e) {
      log('Error fetching private messages: $e');
      throw Exception('Error fetching private messages: $e');
    }
  }
}
