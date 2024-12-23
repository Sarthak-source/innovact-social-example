import 'package:flutter/foundation.dart';
import 'package:inovact/features/messages/domain/entities/message.dart';

class MessageState {
  final List<Message> messages; // List of chat messages
  final bool isLoading; // Loading indicator for fetching messages
  final String? error; // Error message, if any
  final bool isConnected; // Connection status with the socket
  final dynamic receivedData; // Data received from the socket

  const MessageState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
    this.isConnected = false,
    this.receivedData,
  });

  // Custom equality method
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MessageState &&
        listEquals(other.messages, messages) &&
        other.isLoading == isLoading &&
        other.error == error &&
        other.isConnected == isConnected &&
        other.receivedData == receivedData;
  }

  @override
  int get hashCode {
    return messages.hashCode ^
        isLoading.hashCode ^
        error.hashCode ^
        isConnected.hashCode ^
        receivedData.hashCode;
  }

  // Copy constructor for immutability
  MessageState copyWith({
    List<Message>? messages,
    bool? isLoading,
    String? error,
    bool? isConnected,
    dynamic receivedData,
  }) {
    return MessageState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isConnected: isConnected ?? this.isConnected,
      receivedData: receivedData ?? this.receivedData,
    );
  }
}
