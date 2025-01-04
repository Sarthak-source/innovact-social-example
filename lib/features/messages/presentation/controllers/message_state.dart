import 'package:flutter/foundation.dart';
import 'package:inovact/features/messages/domain/entities/connections.dart';
import 'package:inovact/features/messages/domain/entities/message.dart';

class MessageState {
  final List<Connection> connections; // List of connections
  final List<Message> messages; // List of chat messages
  final bool isLoading; // Loading indicator for fetching messages
  final String? error; // Error message, if any
  final bool isConnected; // Connection status with the socket
  final dynamic receivedData; // Data received from the socket

  const MessageState({
    this.messages = const [],
    this.connections = const [],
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
        listEquals(other.connections, connections) &&
        other.isLoading == isLoading &&
        other.error == error &&
        other.isConnected == isConnected &&
        other.receivedData == receivedData;
  }

  @override
  int get hashCode {
    return messages.hashCode ^
        connections.hashCode ^
        isLoading.hashCode ^
        error.hashCode ^
        isConnected.hashCode ^
        receivedData.hashCode;
  }

  // Copy constructor for immutability
  MessageState copyWith({
    List<Message>? messages,
    bool? isLoading,
    List<Connection>? connections, // Corrected here
    String? error,
    bool? isConnected,
    dynamic receivedData,
  }) {
    return MessageState(
      messages: messages ?? this.messages,
      connections: connections ?? this.connections, // Corrected here
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isConnected: isConnected ?? this.isConnected,
      receivedData: receivedData ?? this.receivedData,
    );
  }
}
