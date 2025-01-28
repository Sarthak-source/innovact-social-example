import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/features/messages/data/data_sources/messages_api_service.dart';
import 'package:inovact/features/messages/domain/entities/connections.dart';
import 'package:inovact/features/messages/domain/entities/message.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import 'message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  final MessagesSocketRepository _socketRepository;

  MessageCubit(this._socketRepository) : super(MessageState()) {
    _initializeSocket();
    fetchMessageUsers();
  }

  void _initializeSocket() {
    _socketRepository.onPrivateMessage((data) {
      log('Private message received in cubit: $data');
      // emit(state
      //     .copyWith(messages: [...state.messages, Message.fromJson(data)]));
    });

    _socketRepository.onConnectError((error) {
      log('Socket connection error: $error');
      emit(
          state.copyWith(isConnected: false, error: 'Socket connection error'));
    });

    _socketRepository
        .connect(); // Ensure socket connects when ChatBloc is initialized

    state.copyWith(isConnected: true);
  }

  void addMessage(Map<String, dynamic> rawData) {
    final int senderId = rawData['senderId'];
    final String messageContent = rawData['message'] ?? '';

    // Check if the message already exists in the state
    final existingMessage = state.messages.firstWhere(
      (message) =>
          message.sender?.id == senderId && message.message == messageContent,
      orElse: () => Message(
        // Return a default Message if no matching message is found
        id: -1,
        sender: Sender(
          id: senderId,
          firstName: 'Unknown',
          lastName: 'Unknown',
          role: 'User',
          avatar: '',
        ),
        message: '', // Default message content
        createdAt: DateTime.now(),
        isSeen: false,
      ),
    );

    // If message already exists, don't add it again
    if (existingMessage.message == messageContent) {
      log('Message already exists, not adding again');
      return;
    }

    // Find an existing message with the same senderId (allow duplicates)
    final senderMessage = state.messages.firstWhere(
      (message) => message.sender?.id == senderId,
      orElse: () => Message(
        id: -1, // Temporary ID for unmatched cases
        sender: Sender(
          id: senderId,
          firstName: 'Unknown', // Default or replace if available in rawData
          lastName: 'Unknown',
          role: 'User',
          avatar: '',
        ),
        message: '', // Default message content
        createdAt: DateTime.now(),
        isSeen: false,
      ),
    );

    // Create a new message using the existing sender data
    final newMessage = senderMessage.copyWith(
      id: DateTime.now().millisecondsSinceEpoch, // Generate a new unique ID
      message: messageContent,
      createdAt: DateTime.now(),
      isSeen: false,
    );

    // Update the state by adding the new message
    emit(state.copyWith(messages: [...state.messages, newMessage]));
  }

  void setConnectionError(String error) {
    emit(state.copyWith(isConnected: false, error: error));
  }

  void sendMessage(Message message) async {
    try {
      //emit(state.copyWith(isLoading: true)); // Show loading state when sending a message
      //_socketRepository.sendMessage(message.receiver!.id, message.message);

      // After sending the message, add it to the state and mark the loading as complete
      emit(state.copyWith(
        messages: [...state.messages, message],
        isLoading: false,
        error: null, // Clear any previous errors
      ));
    } catch (error) {
      log('Error sending message: $error');
      emit(state.copyWith(isLoading: false, error: 'Failed to send message'));
    }
  }

  @override
  Future<void> close() {
    _socketRepository
        .dispose(); // Dispose of the socket when the Bloc is closed
    return super.close();
  }

  Future<void> fetchMessageUsers() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final messagesData = await _socketRepository.getMessageUsers();
      final messages = (messagesData as List)
          .map((e) => Connection.fromJson(e))
          .toList(); // Assuming `Message` has a `fromJson` factory method

      emit(state.copyWith(connections: messages, isLoading: false));
    } catch (error) {
      log('Error fetching messages: $error');
      emit(state.copyWith(isLoading: false, error: 'Failed to fetch messages'));
    }
  }

  Future<void> fetchPrivateMessages(int userId) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final messagesData = await _socketRepository.getPrivateMessages(userId);
      final messages = messagesData
          .map((e) => Message.fromJson(e))
          .toList(); // Assuming `Message` has a `fromJson` factory method

      emit(state.copyWith(messages: messages, isLoading: false));
    } catch (error) {
      log('Error fetching private messages: $error');
      emit(state.copyWith(isLoading: false, error: 'Failed to fetch messages'));
    }
  }

  Future<void> initializeSocket(socket) async {
    final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
    log("Attempting to read user token from secure storage...");

    try {
      final String? token = await secureStorage.read(key: 'user_token');

      if (token == null) {
        log("No token found for socket connection.");
        return;
      }

      log("Token found: $token. Attempting to initialize socket connection...");

      socket.value = io.io(
        ApiEndpoints.socketUrl,
        io.OptionBuilder().setTransports(['websocket']).setExtraHeaders(
            {'authorization': token}).build(),
      );

      log("Socket connection initialized with URL: ${ApiEndpoints.socketUrl}");

      socket.value!.onConnect((_) {
        log("Socket connected successfully!");
      });

      socket.value!.onError((data) {
        log("Socket error: $data");
      });

      socket.value!.onDisconnect((_) {
        log("Socket disconnected");
      });
    } catch (e, stackTrace) {
      log("Error during socket initialization: $e", stackTrace: stackTrace);
    }
  }
}
