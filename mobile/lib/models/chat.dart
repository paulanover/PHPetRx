import 'package:json_annotation/json_annotation.dart';

part 'chat.g.dart';

@JsonSerializable()
class ChatConversation {
  final String id;
  final String petOwnerId;
  final String vetId;
  final String? petId;
  final String? appointmentId;
  final String title;
  final ConversationType type;
  final ConversationStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastMessageAt;
  final ChatMessage? lastMessage;
  final int unreadCount;
  final bool isArchived;
  final Map<String, dynamic>? metadata;

  const ChatConversation({
    required this.id,
    required this.petOwnerId,
    required this.vetId,
    this.petId,
    this.appointmentId,
    required this.title,
    required this.type,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.lastMessageAt,
    this.lastMessage,
    required this.unreadCount,
    this.isArchived = false,
    this.metadata,
  });

  factory ChatConversation.fromJson(Map<String, dynamic> json) => 
      _$ChatConversationFromJson(json);
  Map<String, dynamic> toJson() => _$ChatConversationToJson(this);

  ChatConversation copyWith({
    String? id,
    String? petOwnerId,
    String? vetId,
    String? petId,
    String? appointmentId,
    String? title,
    ConversationType? type,
    ConversationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastMessageAt,
    ChatMessage? lastMessage,
    int? unreadCount,
    bool? isArchived,
    Map<String, dynamic>? metadata,
  }) {
    return ChatConversation(
      id: id ?? this.id,
      petOwnerId: petOwnerId ?? this.petOwnerId,
      vetId: vetId ?? this.vetId,
      petId: petId ?? this.petId,
      appointmentId: appointmentId ?? this.appointmentId,
      title: title ?? this.title,
      type: type ?? this.type,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      lastMessage: lastMessage ?? this.lastMessage,
      unreadCount: unreadCount ?? this.unreadCount,
      isArchived: isArchived ?? this.isArchived,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get hasUnreadMessages => unreadCount > 0;
  bool get isActive => status == ConversationStatus.active;
  bool get isOngoing => status == ConversationStatus.active || status == ConversationStatus.waiting;
}

@JsonEnum()
enum ConversationType {
  @JsonValue('consultation')
  consultation,
  @JsonValue('follow_up')
  followUp,
  @JsonValue('emergency')
  emergency,
  @JsonValue('general')
  general,
  @JsonValue('appointment_related')
  appointmentRelated,
}

@JsonEnum()
enum ConversationStatus {
  @JsonValue('active')
  active,
  @JsonValue('waiting')
  waiting,
  @JsonValue('closed')
  closed,
  @JsonValue('archived')
  archived,
}

@JsonSerializable()
class ChatMessage {
  final String id;
  final String conversationId;
  final String senderId;
  final String senderName;
  final UserRole senderRole;
  final String content;
  final MessageType type;
  final DateTime sentAt;
  final DateTime? readAt;
  final DateTime? editedAt;
  final List<MessageAttachment> attachments;
  final String? replyToMessageId;
  final MessageStatus status;
  final Map<String, dynamic>? metadata;

  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.senderName,
    required this.senderRole,
    required this.content,
    required this.type,
    required this.sentAt,
    this.readAt,
    this.editedAt,
    required this.attachments,
    this.replyToMessageId,
    required this.status,
    this.metadata,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) => 
      _$ChatMessageFromJson(json);
  Map<String, dynamic> toJson() => _$ChatMessageToJson(this);

  ChatMessage copyWith({
    String? id,
    String? conversationId,
    String? senderId,
    String? senderName,
    UserRole? senderRole,
    String? content,
    MessageType? type,
    DateTime? sentAt,
    DateTime? readAt,
    DateTime? editedAt,
    List<MessageAttachment>? attachments,
    String? replyToMessageId,
    MessageStatus? status,
    Map<String, dynamic>? metadata,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderRole: senderRole ?? this.senderRole,
      content: content ?? this.content,
      type: type ?? this.type,
      sentAt: sentAt ?? this.sentAt,
      readAt: readAt ?? this.readAt,
      editedAt: editedAt ?? this.editedAt,
      attachments: attachments ?? this.attachments,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      status: status ?? this.status,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isRead => readAt != null;
  bool get isEdited => editedAt != null;
  bool get hasAttachments => attachments.isNotEmpty;
  bool get isFromVet => senderRole == UserRole.vet;
  bool get isFromPetOwner => senderRole == UserRole.petOwner;
  bool get isDelivered => status == MessageStatus.delivered || status == MessageStatus.read;
  bool get isFailed => status == MessageStatus.failed;
}

@JsonEnum()
enum MessageType {
  @JsonValue('text')
  text,
  @JsonValue('image')
  image,
  @JsonValue('file')
  file,
  @JsonValue('audio')
  audio,
  @JsonValue('system')
  system,
  @JsonValue('appointment_update')
  appointmentUpdate,
  @JsonValue('prescription')
  prescription,
}

@JsonEnum()
enum MessageStatus {
  @JsonValue('sending')
  sending,
  @JsonValue('sent')
  sent,
  @JsonValue('delivered')
  delivered,
  @JsonValue('read')
  read,
  @JsonValue('failed')
  failed,
}

@JsonEnum()
enum UserRole {
  @JsonValue('pet_owner')
  petOwner,
  @JsonValue('vet')
  vet,
  @JsonValue('system')
  system,
}

@JsonSerializable()
class MessageAttachment {
  final String id;
  final String fileName;
  final String fileUrl;
  final String mimeType;
  final int fileSize;
  final AttachmentType type;
  final String? thumbnailUrl;
  final Map<String, dynamic>? metadata;

  const MessageAttachment({
    required this.id,
    required this.fileName,
    required this.fileUrl,
    required this.mimeType,
    required this.fileSize,
    required this.type,
    this.thumbnailUrl,
    this.metadata,
  });

  factory MessageAttachment.fromJson(Map<String, dynamic> json) => 
      _$MessageAttachmentFromJson(json);
  Map<String, dynamic> toJson() => _$MessageAttachmentToJson(this);

  String get fileSizeFormatted {
    if (fileSize < 1024) return '${fileSize}B';
    if (fileSize < 1024 * 1024) return '${(fileSize / 1024).toStringAsFixed(1)}KB';
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)}MB';
  }

  bool get isImage => type == AttachmentType.image;
  bool get isDocument => type == AttachmentType.document;
  bool get isAudio => type == AttachmentType.audio;
}

@JsonEnum()
enum AttachmentType {
  @JsonValue('image')
  image,
  @JsonValue('document')
  document,
  @JsonValue('audio')
  audio,
  @JsonValue('other')
  other,
}

@JsonSerializable()
class SendMessageRequest {
  final String conversationId;
  final String content;
  final MessageType type;
  final List<String>? attachmentIds;
  final String? replyToMessageId;

  const SendMessageRequest({
    required this.conversationId,
    required this.content,
    required this.type,
    this.attachmentIds,
    this.replyToMessageId,
  });

  factory SendMessageRequest.fromJson(Map<String, dynamic> json) => 
      _$SendMessageRequestFromJson(json);
  Map<String, dynamic> toJson() => _$SendMessageRequestToJson(this);
}

@JsonSerializable()
class CreateConversationRequest {
  final String vetId;
  final String? petId;
  final String? appointmentId;
  final String title;
  final ConversationType type;
  final String? initialMessage;

  const CreateConversationRequest({
    required this.vetId,
    this.petId,
    this.appointmentId,
    required this.title,
    required this.type,
    this.initialMessage,
  });

  factory CreateConversationRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateConversationRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateConversationRequestToJson(this);
}

@JsonSerializable()
class ChatParticipant {
  final String userId;
  final String name;
  final UserRole role;
  final String? avatarUrl;
  final bool isOnline;
  final DateTime? lastSeen;
  final bool hasUnreadMessages;

  const ChatParticipant({
    required this.userId,
    required this.name,
    required this.role,
    this.avatarUrl,
    required this.isOnline,
    this.lastSeen,
    required this.hasUnreadMessages,
  });

  factory ChatParticipant.fromJson(Map<String, dynamic> json) => 
      _$ChatParticipantFromJson(json);
  Map<String, dynamic> toJson() => _$ChatParticipantToJson(this);

  String get displayName => name;
  String get roleDisplayName {
    switch (role) {
      case UserRole.petOwner:
        return 'Pet Owner';
      case UserRole.vet:
        return 'Veterinarian';
      case UserRole.system:
        return 'System';
    }
  }
}

@JsonSerializable()
class TypingIndicator {
  final String conversationId;
  final String userId;
  final String userName;
  final DateTime timestamp;

  const TypingIndicator({
    required this.conversationId,
    required this.userId,
    required this.userName,
    required this.timestamp,
  });

  factory TypingIndicator.fromJson(Map<String, dynamic> json) => 
      _$TypingIndicatorFromJson(json);
  Map<String, dynamic> toJson() => _$TypingIndicatorToJson(this);

  bool get isExpired => DateTime.now().difference(timestamp).inSeconds > 3;
}

@JsonSerializable()
class ChatNotification {
  final String id;
  final String conversationId;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime createdAt;
  final bool isRead;
  final Map<String, dynamic>? data;

  const ChatNotification({
    required this.id,
    required this.conversationId,
    required this.title,
    required this.body,
    required this.type,
    required this.createdAt,
    required this.isRead,
    this.data,
  });

  factory ChatNotification.fromJson(Map<String, dynamic> json) => 
      _$ChatNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$ChatNotificationToJson(this);
}

@JsonEnum()
enum NotificationType {
  @JsonValue('new_message')
  newMessage,
  @JsonValue('new_conversation')
  newConversation,
  @JsonValue('conversation_closed')
  conversationClosed,
  @JsonValue('vet_online')
  vetOnline,
  @JsonValue('urgent_message')
  urgentMessage,
}
