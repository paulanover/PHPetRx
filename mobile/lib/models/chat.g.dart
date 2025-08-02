// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatConversation _$ChatConversationFromJson(Map<String, dynamic> json) =>
    ChatConversation(
      id: json['id'] as String,
      petOwnerId: json['petOwnerId'] as String,
      vetId: json['vetId'] as String,
      petId: json['petId'] as String?,
      appointmentId: json['appointmentId'] as String?,
      title: json['title'] as String,
      type: $enumDecode(_$ConversationTypeEnumMap, json['type']),
      status: $enumDecode(_$ConversationStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      lastMessageAt: json['lastMessageAt'] == null
          ? null
          : DateTime.parse(json['lastMessageAt'] as String),
      lastMessage: json['lastMessage'] == null
          ? null
          : ChatMessage.fromJson(json['lastMessage'] as Map<String, dynamic>),
      unreadCount: (json['unreadCount'] as num).toInt(),
      isArchived: json['isArchived'] as bool? ?? false,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChatConversationToJson(ChatConversation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petOwnerId': instance.petOwnerId,
      'vetId': instance.vetId,
      'petId': instance.petId,
      'appointmentId': instance.appointmentId,
      'title': instance.title,
      'type': _$ConversationTypeEnumMap[instance.type]!,
      'status': _$ConversationStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'lastMessageAt': instance.lastMessageAt?.toIso8601String(),
      'lastMessage': instance.lastMessage,
      'unreadCount': instance.unreadCount,
      'isArchived': instance.isArchived,
      'metadata': instance.metadata,
    };

const _$ConversationTypeEnumMap = {
  ConversationType.consultation: 'consultation',
  ConversationType.followUp: 'follow_up',
  ConversationType.emergency: 'emergency',
  ConversationType.general: 'general',
  ConversationType.appointmentRelated: 'appointment_related',
};

const _$ConversationStatusEnumMap = {
  ConversationStatus.active: 'active',
  ConversationStatus.waiting: 'waiting',
  ConversationStatus.closed: 'closed',
  ConversationStatus.archived: 'archived',
};

ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => ChatMessage(
      id: json['id'] as String,
      conversationId: json['conversationId'] as String,
      senderId: json['senderId'] as String,
      senderName: json['senderName'] as String,
      senderRole: $enumDecode(_$UserRoleEnumMap, json['senderRole']),
      content: json['content'] as String,
      type: $enumDecode(_$MessageTypeEnumMap, json['type']),
      sentAt: DateTime.parse(json['sentAt'] as String),
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      editedAt: json['editedAt'] == null
          ? null
          : DateTime.parse(json['editedAt'] as String),
      attachments: (json['attachments'] as List<dynamic>)
          .map((e) => MessageAttachment.fromJson(e as Map<String, dynamic>))
          .toList(),
      replyToMessageId: json['replyToMessageId'] as String?,
      status: $enumDecode(_$MessageStatusEnumMap, json['status']),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChatMessageToJson(ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversationId': instance.conversationId,
      'senderId': instance.senderId,
      'senderName': instance.senderName,
      'senderRole': _$UserRoleEnumMap[instance.senderRole]!,
      'content': instance.content,
      'type': _$MessageTypeEnumMap[instance.type]!,
      'sentAt': instance.sentAt.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'editedAt': instance.editedAt?.toIso8601String(),
      'attachments': instance.attachments,
      'replyToMessageId': instance.replyToMessageId,
      'status': _$MessageStatusEnumMap[instance.status]!,
      'metadata': instance.metadata,
    };

const _$UserRoleEnumMap = {
  UserRole.petOwner: 'pet_owner',
  UserRole.vet: 'vet',
  UserRole.system: 'system',
};

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.image: 'image',
  MessageType.file: 'file',
  MessageType.audio: 'audio',
  MessageType.system: 'system',
  MessageType.appointmentUpdate: 'appointment_update',
  MessageType.prescription: 'prescription',
};

const _$MessageStatusEnumMap = {
  MessageStatus.sending: 'sending',
  MessageStatus.sent: 'sent',
  MessageStatus.delivered: 'delivered',
  MessageStatus.read: 'read',
  MessageStatus.failed: 'failed',
};

MessageAttachment _$MessageAttachmentFromJson(Map<String, dynamic> json) =>
    MessageAttachment(
      id: json['id'] as String,
      fileName: json['fileName'] as String,
      fileUrl: json['fileUrl'] as String,
      mimeType: json['mimeType'] as String,
      fileSize: (json['fileSize'] as num).toInt(),
      type: $enumDecode(_$AttachmentTypeEnumMap, json['type']),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$MessageAttachmentToJson(MessageAttachment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fileName': instance.fileName,
      'fileUrl': instance.fileUrl,
      'mimeType': instance.mimeType,
      'fileSize': instance.fileSize,
      'type': _$AttachmentTypeEnumMap[instance.type]!,
      'thumbnailUrl': instance.thumbnailUrl,
      'metadata': instance.metadata,
    };

const _$AttachmentTypeEnumMap = {
  AttachmentType.image: 'image',
  AttachmentType.document: 'document',
  AttachmentType.audio: 'audio',
  AttachmentType.other: 'other',
};

SendMessageRequest _$SendMessageRequestFromJson(Map<String, dynamic> json) =>
    SendMessageRequest(
      conversationId: json['conversationId'] as String,
      content: json['content'] as String,
      type: $enumDecode(_$MessageTypeEnumMap, json['type']),
      attachmentIds: (json['attachmentIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      replyToMessageId: json['replyToMessageId'] as String?,
    );

Map<String, dynamic> _$SendMessageRequestToJson(SendMessageRequest instance) =>
    <String, dynamic>{
      'conversationId': instance.conversationId,
      'content': instance.content,
      'type': _$MessageTypeEnumMap[instance.type]!,
      'attachmentIds': instance.attachmentIds,
      'replyToMessageId': instance.replyToMessageId,
    };

CreateConversationRequest _$CreateConversationRequestFromJson(
        Map<String, dynamic> json) =>
    CreateConversationRequest(
      vetId: json['vetId'] as String,
      petId: json['petId'] as String?,
      appointmentId: json['appointmentId'] as String?,
      title: json['title'] as String,
      type: $enumDecode(_$ConversationTypeEnumMap, json['type']),
      initialMessage: json['initialMessage'] as String?,
    );

Map<String, dynamic> _$CreateConversationRequestToJson(
        CreateConversationRequest instance) =>
    <String, dynamic>{
      'vetId': instance.vetId,
      'petId': instance.petId,
      'appointmentId': instance.appointmentId,
      'title': instance.title,
      'type': _$ConversationTypeEnumMap[instance.type]!,
      'initialMessage': instance.initialMessage,
    };

ChatParticipant _$ChatParticipantFromJson(Map<String, dynamic> json) =>
    ChatParticipant(
      userId: json['userId'] as String,
      name: json['name'] as String,
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      avatarUrl: json['avatarUrl'] as String?,
      isOnline: json['isOnline'] as bool,
      lastSeen: json['lastSeen'] == null
          ? null
          : DateTime.parse(json['lastSeen'] as String),
      hasUnreadMessages: json['hasUnreadMessages'] as bool,
    );

Map<String, dynamic> _$ChatParticipantToJson(ChatParticipant instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'name': instance.name,
      'role': _$UserRoleEnumMap[instance.role]!,
      'avatarUrl': instance.avatarUrl,
      'isOnline': instance.isOnline,
      'lastSeen': instance.lastSeen?.toIso8601String(),
      'hasUnreadMessages': instance.hasUnreadMessages,
    };

TypingIndicator _$TypingIndicatorFromJson(Map<String, dynamic> json) =>
    TypingIndicator(
      conversationId: json['conversationId'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$TypingIndicatorToJson(TypingIndicator instance) =>
    <String, dynamic>{
      'conversationId': instance.conversationId,
      'userId': instance.userId,
      'userName': instance.userName,
      'timestamp': instance.timestamp.toIso8601String(),
    };

ChatNotification _$ChatNotificationFromJson(Map<String, dynamic> json) =>
    ChatNotification(
      id: json['id'] as String,
      conversationId: json['conversationId'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      isRead: json['isRead'] as bool,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChatNotificationToJson(ChatNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversationId': instance.conversationId,
      'title': instance.title,
      'body': instance.body,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'isRead': instance.isRead,
      'data': instance.data,
    };

const _$NotificationTypeEnumMap = {
  NotificationType.newMessage: 'new_message',
  NotificationType.newConversation: 'new_conversation',
  NotificationType.conversationClosed: 'conversation_closed',
  NotificationType.vetOnline: 'vet_online',
  NotificationType.urgentMessage: 'urgent_message',
};
