import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/messages/data/data_sources/messages_api_service.dart';
import 'package:inovact/features/messages/domain/entities/message.dart';
import 'package:inovact/features/messages/presentation/controllers/message_state.dart';

class MessageCubit extends Cubit<MessageState> {
  final MessagesSocketRepository _socketRepository;

  MessageCubit(this._socketRepository) : super(MessageState()) {
    _initializeSocket();
  }

  void _initializeSocket() {
    _socketRepository.onPrivateMessage((data) {
      emit(state.copyWith(messages: data));
    });

    _socketRepository.onConnectError((error) {
      log('Socket connection error: $error');
      emit(
          state.copyWith(isConnected: false, error: 'Socket connection error'));
    });

    _socketRepository
        .connect(); // Ensure socket connects when ChatBloc is initialized
  }

  void sendMessage(Message message) async {
    if (!state.isConnected) {
      emit(state.copyWith(error: 'Socket is not connected'));
      return;
    }

    try {
      _socketRepository.sendMessage(message.receiverId, message.message);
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
}
