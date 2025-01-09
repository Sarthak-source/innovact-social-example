import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/messages/data/data_sources/messages_api_service.dart';
import 'package:inovact/features/messages/domain/entities/connections.dart';
import 'package:inovact/features/messages/domain/entities/message.dart';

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
  }

  void addMessage(Message message) {
    emit(state.copyWith(messages: [...state.messages, message]));
  }

  void setConnectionError(String error) {
    emit(state.copyWith(isConnected: false, error: error));
  }

  void sendMessage(Message message) async {
    if (!state.isConnected) {
      emit(state.copyWith(error: 'Socket is not connected'));
      return;
    }

    try {
      _socketRepository.sendMessage(message.receiver.id, message.message);
      emit(state
          .copyWith(messages: [...state.messages, message], isLoading: false));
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
}
