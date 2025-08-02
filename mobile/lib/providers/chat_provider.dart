import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/chat.dart';
import '../services/api/mock_chat_service.dart';
import '../constants/api_constants.dart';

// Mock mode toggle
const bool kUseMockChat = true;

// Chat conversations provider
final chatConversationsProvider = StateNotifierProvider<ChatConversationsNotifier, AsyncValue<List<ChatConversation>>>((ref) {
  return ChatConversationsNotifier();
});

// Messages for specific conversation
final conversationMessagesProvider = StateNotifierProvider.family<ConversationMessagesNotifier, AsyncValue<List<ChatMessage>>, String>((ref, conversationId) {
  return ConversationMessagesNotifier(conversationId);
});

// Unread message count provider
final unreadMessageCountProvider = FutureProvider<int>((ref) async {
  return kUseMockChat
      ? await MockChatService.getUnreadMessageCount()
      : throw UnimplementedError('Real API not implemented yet');
});

// Active conversation provider
final activeConversationProvider = StateProvider<ChatConversation?>((ref) => null);

// Typing indicator provider
final typingIndicatorProvider = StateProvider<TypingIndicator?>((ref) => null);

class ChatConversationsNotifier extends StateNotifier<AsyncValue<List<ChatConversation>>> {
  ChatConversationsNotifier() : super(const AsyncValue.loading()) {
    loadConversations();
  }

  Future<void> loadConversations({
    ConversationStatus? status,
    bool includeArchived = false,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      final conversations = kUseMockChat
          ? await MockChatService.getConversations(
              status: status,
              includeArchived: includeArchived,
            )
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(conversations);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<ChatConversation> createConversation(CreateConversationRequest request) async {
    print('DEBUG: ChatConversationsNotifier.createConversation called');
    
    try {
      final newConversation = kUseMockChat
          ? await MockChatService.createConversation(request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: Conversation created: ${newConversation.id}');
      
      // Add to existing conversations
      state.whenData((conversations) {
        state = AsyncValue.data([newConversation, ...conversations]);
      });
      
      return newConversation;
    } catch (error, stackTrace) {
      print('DEBUG: Error creating conversation: $error');
      rethrow;
    }
  }

  Future<void> markConversationAsRead(String conversationId) async {
    try {
      if (kUseMockChat) {
        await MockChatService.markConversationAsRead(conversationId);
      } else {
        throw UnimplementedError('Real API not implemented yet');
      }
      
      // Update conversation in state
      state.whenData((conversations) {
        final updatedConversations = conversations.map((conv) {
          if (conv.id == conversationId) {
            return conv.copyWith(unreadCount: 0);
          }
          return conv;
        }).toList();
        state = AsyncValue.data(updatedConversations);
      });
    } catch (error) {
      rethrow;
    }
  }

  Future<void> archiveConversation(String conversationId) async {
    try {
      if (kUseMockChat) {
        await MockChatService.archiveConversation(conversationId);
      } else {
        throw UnimplementedError('Real API not implemented yet');
      }
      
      // Remove from active conversations
      state.whenData((conversations) {
        final updatedConversations = conversations
            .where((conv) => conv.id != conversationId)
            .toList();
        state = AsyncValue.data(updatedConversations);
      });
    } catch (error) {
      rethrow;
    }
  }

  void updateConversationLastMessage(String conversationId, ChatMessage message) {
    state.whenData((conversations) {
      final updatedConversations = conversations.map((conv) {
        if (conv.id == conversationId) {
          return conv.copyWith(
            lastMessage: message,
            lastMessageAt: message.sentAt,
            updatedAt: message.sentAt,
            unreadCount: message.senderRole == UserRole.vet ? conv.unreadCount + 1 : conv.unreadCount,
          );
        }
        return conv;
      }).toList();
      
      // Sort by last message time
      updatedConversations.sort((a, b) {
        final aTime = a.lastMessageAt ?? a.updatedAt;
        final bTime = b.lastMessageAt ?? b.updatedAt;
        return bTime.compareTo(aTime);
      });
      
      state = AsyncValue.data(updatedConversations);
    });
  }

  void refresh() {
    loadConversations();
  }
}

class ConversationMessagesNotifier extends StateNotifier<AsyncValue<List<ChatMessage>>> {
  final String conversationId;
  
  ConversationMessagesNotifier(this.conversationId) : super(const AsyncValue.loading()) {
    loadMessages();
  }

  Future<void> loadMessages({
    int limit = 50,
    String? beforeMessageId,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      final messages = kUseMockChat
          ? await MockChatService.getMessages(
              conversationId,
              limit: limit,
              beforeMessageId: beforeMessageId,
            )
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(messages);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<ChatMessage> sendMessage(SendMessageRequest request) async {
    print('DEBUG: ConversationMessagesNotifier.sendMessage called');
    
    try {
      final newMessage = kUseMockChat
          ? await MockChatService.sendMessage(request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: Message sent: ${newMessage.id}');
      
      // Add to existing messages
      state.whenData((messages) {
        state = AsyncValue.data([...messages, newMessage]);
      });
      
      return newMessage;
    } catch (error, stackTrace) {
      print('DEBUG: Error sending message: $error');
      rethrow;
    }
  }

  Future<void> markAsRead(String messageId) async {
    try {
      if (kUseMockChat) {
        await MockChatService.markAsRead(conversationId, messageId);
      } else {
        throw UnimplementedError('Real API not implemented yet');
      }
      
      // Update message in state
      state.whenData((messages) {
        final updatedMessages = messages.map((msg) {
          if (msg.id == messageId) {
            return msg.copyWith(
              readAt: DateTime.now(),
              status: MessageStatus.read,
            );
          }
          return msg;
        }).toList();
        state = AsyncValue.data(updatedMessages);
      });
    } catch (error) {
      rethrow;
    }
  }

  void addMessage(ChatMessage message) {
    state.whenData((messages) {
      state = AsyncValue.data([...messages, message]);
    });
  }

  void updateMessageStatus(String messageId, MessageStatus status, {DateTime? readAt}) {
    state.whenData((messages) {
      final updatedMessages = messages.map((msg) {
        if (msg.id == messageId) {
          return msg.copyWith(
            status: status,
            readAt: readAt,
          );
        }
        return msg;
      }).toList();
      state = AsyncValue.data(updatedMessages);
    });
  }

  void refresh() {
    loadMessages();
  }
}

// Helper providers
final hasUnreadMessagesProvider = Provider<bool>((ref) {
  final unreadCountAsync = ref.watch(unreadMessageCountProvider);
  return unreadCountAsync.whenOrNull(
    data: (count) => count > 0,
  ) ?? false;
});

final activeConversationMessagesProvider = Provider<AsyncValue<List<ChatMessage>>>((ref) {
  final activeConversation = ref.watch(activeConversationProvider);
  if (activeConversation == null) {
    return const AsyncValue.data([]);
  }
  return ref.watch(conversationMessagesProvider(activeConversation.id));
});

final conversationParticipantsProvider = FutureProvider.family<List<ChatParticipant>, String>((ref, conversationId) async {
  return kUseMockChat
      ? await MockChatService.getParticipants(conversationId)
      : throw UnimplementedError('Real API not implemented yet');
});
