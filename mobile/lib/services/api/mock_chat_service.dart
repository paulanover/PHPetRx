import '../../../models/chat.dart';

class MockChatService {
  static final List<ChatConversation> _conversations = [
    ChatConversation(
      id: '1',
      petOwnerId: 'demo-user',
      vetId: '1',
      petId: '1', // Buddy
      title: 'Follow-up: Buddy\'s Ear Infection',
      type: ConversationType.followUp,
      status: ConversationStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
      lastMessageAt: DateTime.now().subtract(const Duration(minutes: 30)),
      unreadCount: 2,
      lastMessage: ChatMessage(
        id: 'msg_3',
        conversationId: '1',
        senderId: '1',
        senderName: 'Dr. Sarah Johnson',
        senderRole: UserRole.vet,
        content: 'Great to hear Buddy is feeling better! Continue the ear drops for 2 more days and let me know if you notice any changes.',
        type: MessageType.text,
        sentAt: DateTime.now().subtract(const Duration(minutes: 30)),
        attachments: [],
        status: MessageStatus.delivered,
      ),
    ),
    ChatConversation(
      id: '2',
      petOwnerId: 'demo-user',
      vetId: '2',
      petId: '2', // Luna
      title: 'Post-Dental Care Questions',
      type: ConversationType.consultation,
      status: ConversationStatus.waiting,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 4)),
      lastMessageAt: DateTime.now().subtract(const Duration(hours: 4)),
      unreadCount: 0,
      lastMessage: ChatMessage(
        id: 'msg_6',
        conversationId: '2',
        senderId: 'demo-user',
        senderName: 'John Doe',
        senderRole: UserRole.petOwner,
        content: 'Luna seems to be eating normally now. Should I continue with the soft food for a few more days?',
        type: MessageType.text,
        sentAt: DateTime.now().subtract(const Duration(hours: 4)),
        attachments: [],
        status: MessageStatus.read,
      ),
    ),
    ChatConversation(
      id: '3',
      petOwnerId: 'demo-user',
      vetId: '3',
      petId: '3', // Max
      title: 'Allergy Management Discussion',
      type: ConversationType.consultation,
      status: ConversationStatus.active,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      updatedAt: DateTime.now().subtract(const Duration(minutes: 15)),
      lastMessageAt: DateTime.now().subtract(const Duration(minutes: 15)),
      unreadCount: 1,
      lastMessage: ChatMessage(
        id: 'msg_9',
        conversationId: '3',
        senderId: '3',
        senderName: 'Dr. Michael Brown',
        senderRole: UserRole.vet,
        content: 'The photos look good! The redness is definitely improving. How is Max responding to the new diet?',
        type: MessageType.text,
        sentAt: DateTime.now().subtract(const Duration(minutes: 15)),
        attachments: [],
        status: MessageStatus.delivered,
      ),
    ),
  ];

  static final List<ChatMessage> _messages = [
    // Conversation 1 messages (Buddy's ear infection follow-up)
    ChatMessage(
      id: 'msg_1',
      conversationId: '1',
      senderId: 'demo-user',
      senderName: 'John Doe',
      senderRole: UserRole.petOwner,
      content: 'Hi Dr. Johnson, I wanted to update you on Buddy\'s ear infection. He seems much better after 3 days of the ear drops.',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(days: 2)),
      readAt: DateTime.now().subtract(const Duration(days: 2, minutes: -5)),
      attachments: [],
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'msg_2',
      conversationId: '1',
      senderId: '1',
      senderName: 'Dr. Sarah Johnson',
      senderRole: UserRole.vet,
      content: 'That\'s wonderful news! Is he still shaking his head or scratching at his ear?',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(days: 1, hours: 20)),
      readAt: DateTime.now().subtract(const Duration(days: 1, hours: 19)),
      attachments: [],
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'msg_3',
      conversationId: '1',
      senderId: 'demo-user',
      senderName: 'John Doe',
      senderRole: UserRole.petOwner,
      content: 'Much less head shaking! Maybe once or twice today compared to constantly before. The scratching has almost stopped completely.',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(hours: 2)),
      readAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
      attachments: [],
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'msg_4',
      conversationId: '1',
      senderId: '1',
      senderName: 'Dr. Sarah Johnson',
      senderRole: UserRole.vet,
      content: 'Great to hear Buddy is feeling better! Continue the ear drops for 2 more days and let me know if you notice any changes.',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(minutes: 30)),
      attachments: [],
      status: MessageStatus.delivered,
    ),

    // Conversation 2 messages (Luna's dental care)
    ChatMessage(
      id: 'msg_5',
      conversationId: '2',
      senderId: 'demo-user',
      senderName: 'John Doe',
      senderRole: UserRole.petOwner,
      content: 'Hi Dr. Martinez, Luna had her dental cleaning yesterday. She\'s been a bit quiet today. Is this normal?',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(days: 1)),
      readAt: DateTime.now().subtract(const Duration(hours: 20)),
      attachments: [],
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'msg_6',
      conversationId: '2',
      senderId: '2',
      senderName: 'Dr. Carlos Martinez',
      senderRole: UserRole.vet,
      content: 'Yes, it\'s completely normal for cats to be quieter after dental procedures. The anesthesia can make them feel a bit off for 24-48 hours. Make sure she\'s drinking water and offer soft food.',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(hours: 18)),
      readAt: DateTime.now().subtract(const Duration(hours: 6)),
      attachments: [],
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'msg_7',
      conversationId: '2',
      senderId: 'demo-user',
      senderName: 'John Doe',
      senderRole: UserRole.petOwner,
      content: 'Luna seems to be eating normally now. Should I continue with the soft food for a few more days?',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(hours: 4)),
      attachments: [],
      status: MessageStatus.sent,
    ),

    // Conversation 3 messages (Max's allergies)
    ChatMessage(
      id: 'msg_8',
      conversationId: '3',
      senderId: 'demo-user',
      senderName: 'John Doe',
      senderRole: UserRole.petOwner,
      content: 'Dr. Brown, I took some photos of Max\'s skin condition. The redness seems to be improving with the new medication.',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(hours: 2)),
      readAt: DateTime.now().subtract(const Duration(hours: 1)),
      attachments: [
        MessageAttachment(
          id: 'att_1',
          fileName: 'max_skin_condition.jpg',
          fileUrl: 'https://example.com/attachments/max_skin_condition.jpg',
          mimeType: 'image/jpeg',
          fileSize: 245760,
          type: AttachmentType.image,
          thumbnailUrl: 'https://example.com/thumbnails/max_skin_condition_thumb.jpg',
        ),
      ],
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'msg_9',
      conversationId: '3',
      senderId: '3',
      senderName: 'Dr. Michael Brown',
      senderRole: UserRole.vet,
      content: 'The photos look good! The redness is definitely improving. How is Max responding to the new diet?',
      type: MessageType.text,
      sentAt: DateTime.now().subtract(const Duration(minutes: 15)),
      attachments: [],
      status: MessageStatus.delivered,
    ),
  ];

  static final List<ChatParticipant> _participants = [
    ChatParticipant(
      userId: '1',
      name: 'Dr. Sarah Johnson',
      role: UserRole.vet,
      avatarUrl: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&h=150&fit=crop&crop=face',
      isOnline: true,
      hasUnreadMessages: false,
    ),
    ChatParticipant(
      userId: '2',
      name: 'Dr. Carlos Martinez',
      role: UserRole.vet,
      avatarUrl: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=150&h=150&fit=crop&crop=face',
      isOnline: false,
      lastSeen: DateTime.now().subtract(const Duration(hours: 2)),
      hasUnreadMessages: false,
    ),
    ChatParticipant(
      userId: '3',
      name: 'Dr. Michael Brown',
      role: UserRole.vet,
      avatarUrl: 'https://images.unsplash.com/photo-1582750433449-648ed127bb54?w=150&h=150&fit=crop&crop=face',
      isOnline: true,
      hasUnreadMessages: false,
    ),
    ChatParticipant(
      userId: 'demo-user',
      name: 'John Doe',
      role: UserRole.petOwner,
      isOnline: true,
      hasUnreadMessages: false,
    ),
  ];

  static Future<List<ChatConversation>> getConversations({
    ConversationStatus? status,
    bool includeArchived = false,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var filtered = List<ChatConversation>.from(_conversations);
    
    if (status != null) {
      filtered = filtered.where((conv) => conv.status == status).toList();
    }
    
    if (!includeArchived) {
      filtered = filtered.where((conv) => !conv.isArchived).toList();
    }
    
    // Sort by last message time (newest first)
    filtered.sort((a, b) {
      final aTime = a.lastMessageAt ?? a.updatedAt;
      final bTime = b.lastMessageAt ?? b.updatedAt;
      return bTime.compareTo(aTime);
    });
    
    print('DEBUG: MockChatService.getConversations');
    print('DEBUG: Status filter: $status, includeArchived: $includeArchived');
    print('DEBUG: Returning ${filtered.length} conversations');
    
    return filtered;
  }

  static Future<ChatConversation> getConversation(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final conversation = _conversations.firstWhere(
      (conv) => conv.id == id,
      orElse: () => throw Exception('Conversation not found'),
    );
    
    return conversation;
  }

  static Future<List<ChatMessage>> getMessages(
    String conversationId, {
    int limit = 50,
    String? beforeMessageId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    var messages = _messages
        .where((msg) => msg.conversationId == conversationId)
        .toList();
    
    // Sort by sent time (oldest first for chat display)
    messages.sort((a, b) => a.sentAt.compareTo(b.sentAt));
    
    // Apply pagination if beforeMessageId is provided
    if (beforeMessageId != null) {
      final beforeIndex = messages.indexWhere((msg) => msg.id == beforeMessageId);
      if (beforeIndex > 0) {
        messages = messages.sublist(0, beforeIndex);
      }
    }
    
    // Apply limit
    if (messages.length > limit) {
      messages = messages.sublist(messages.length - limit);
    }
    
    print('DEBUG: MockChatService.getMessages for conversation: $conversationId');
    print('DEBUG: Returning ${messages.length} messages');
    
    return messages;
  }

  static Future<ChatMessage> sendMessage(SendMessageRequest request) async {
    print('DEBUG: MockChatService.sendMessage called');
    print('DEBUG: Conversation: ${request.conversationId}');
    print('DEBUG: Content: ${request.content}');
    
    await Future.delayed(const Duration(milliseconds: 600));
    
    final newMessage = ChatMessage(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: request.conversationId,
      senderId: 'demo-user',
      senderName: 'John Doe',
      senderRole: UserRole.petOwner,
      content: request.content,
      type: request.type,
      sentAt: DateTime.now(),
      attachments: [], // TODO: Handle attachments
      replyToMessageId: request.replyToMessageId,
      status: MessageStatus.sent,
    );
    
    _messages.add(newMessage);
    
    // Update conversation's last message
    final conversationIndex = _conversations.indexWhere(
      (conv) => conv.id == request.conversationId,
    );
    
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        lastMessage: newMessage,
        lastMessageAt: newMessage.sentAt,
        updatedAt: newMessage.sentAt,
      );
    }
    
    print('DEBUG: Message sent: ${newMessage.id}');
    
    // Simulate message status updates
    _simulateMessageStatusUpdates(newMessage);
    
    return newMessage;
  }

  static Future<ChatConversation> createConversation(CreateConversationRequest request) async {
    print('DEBUG: MockChatService.createConversation called');
    print('DEBUG: Vet ID: ${request.vetId}');
    print('DEBUG: Title: ${request.title}');
    
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newConversation = ChatConversation(
      id: 'conv_${DateTime.now().millisecondsSinceEpoch}',
      petOwnerId: 'demo-user',
      vetId: request.vetId,
      petId: request.petId,
      appointmentId: request.appointmentId,
      title: request.title,
      type: request.type,
      status: ConversationStatus.active,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      unreadCount: 0,
    );
    
    _conversations.add(newConversation);
    
    // Send initial message if provided
    if (request.initialMessage != null && request.initialMessage!.isNotEmpty) {
      await sendMessage(SendMessageRequest(
        conversationId: newConversation.id,
        content: request.initialMessage!,
        type: MessageType.text,
      ));
    }
    
    print('DEBUG: Conversation created: ${newConversation.id}');
    
    return newConversation;
  }

  static Future<void> markAsRead(String conversationId, String messageId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Mark message as read
    final messageIndex = _messages.indexWhere((msg) => msg.id == messageId);
    if (messageIndex != -1) {
      _messages[messageIndex] = _messages[messageIndex].copyWith(
        readAt: DateTime.now(),
        status: MessageStatus.read,
      );
    }
    
    // Update conversation unread count
    final conversationIndex = _conversations.indexWhere(
      (conv) => conv.id == conversationId,
    );
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        unreadCount: 0,
      );
    }
  }

  static Future<void> markConversationAsRead(String conversationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Mark all messages in conversation as read
    for (int i = 0; i < _messages.length; i++) {
      if (_messages[i].conversationId == conversationId && _messages[i].readAt == null) {
        _messages[i] = _messages[i].copyWith(
          readAt: DateTime.now(),
          status: MessageStatus.read,
        );
      }
    }
    
    // Update conversation unread count
    final conversationIndex = _conversations.indexWhere(
      (conv) => conv.id == conversationId,
    );
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        unreadCount: 0,
      );
    }
  }

  static Future<void> archiveConversation(String conversationId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final conversationIndex = _conversations.indexWhere(
      (conv) => conv.id == conversationId,
    );
    
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        isArchived: true,
        status: ConversationStatus.archived,
      );
    }
  }

  static Future<List<ChatParticipant>> getParticipants(String conversationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final conversation = await getConversation(conversationId);
    
    return _participants.where((participant) =>
        participant.userId == conversation.vetId ||
        participant.userId == conversation.petOwnerId).toList();
  }

  static Future<int> getUnreadMessageCount() async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    return _conversations
        .where((conv) => !conv.isArchived)
        .fold<int>(0, (sum, conv) => sum + conv.unreadCount);
  }

  // Helper method to simulate message status updates
  static void _simulateMessageStatusUpdates(ChatMessage message) {
    // Simulate delivery after 1 second
    Future.delayed(const Duration(seconds: 1), () {
      final messageIndex = _messages.indexWhere((msg) => msg.id == message.id);
      if (messageIndex != -1) {
        _messages[messageIndex] = _messages[messageIndex].copyWith(
          status: MessageStatus.delivered,
        );
      }
    });
    
    // Simulate read status after 30 seconds (if vet is online)
    Future.delayed(const Duration(seconds: 30), () {
      final messageIndex = _messages.indexWhere((msg) => msg.id == message.id);
      if (messageIndex != -1) {
        _messages[messageIndex] = _messages[messageIndex].copyWith(
          status: MessageStatus.read,
          readAt: DateTime.now(),
        );
      }
    });
  }

  // Helper method to simulate vet responses
  static void simulateVetResponse(String conversationId, String vetId, String vetName) {
    final responses = [
      'Thank you for the update! I\'ll review this information.',
      'That sounds like good progress. Please continue with the current treatment.',
      'I\'d like to schedule a follow-up appointment to check on the progress.',
      'The photos look good. Keep monitoring and let me know if anything changes.',
      'This is normal. Continue as prescribed and contact me if you have concerns.',
    ];
    
    Future.delayed(const Duration(seconds: 45), () {
      final response = responses[DateTime.now().millisecond % responses.length];
      
      final vetMessage = ChatMessage(
        id: 'msg_vet_${DateTime.now().millisecondsSinceEpoch}',
        conversationId: conversationId,
        senderId: vetId,
        senderName: vetName,
        senderRole: UserRole.vet,
        content: response,
        type: MessageType.text,
        sentAt: DateTime.now(),
        attachments: [],
        status: MessageStatus.delivered,
      );
      
      _messages.add(vetMessage);
      
      // Update conversation
      final conversationIndex = _conversations.indexWhere(
        (conv) => conv.id == conversationId,
      );
      
      if (conversationIndex != -1) {
        _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
          lastMessage: vetMessage,
          lastMessageAt: vetMessage.sentAt,
          updatedAt: vetMessage.sentAt,
          unreadCount: _conversations[conversationIndex].unreadCount + 1,
        );
      }
    });
  }
}
