import 'package:json_annotation/json_annotation.dart';

part 'notification.g.dart';

@JsonSerializable()
class PushNotification {
  final String id;
  final String userId;
  final String title;
  final String body;
  final NotificationType type;
  final NotificationPriority priority;
  final DateTime createdAt;
  final DateTime? scheduledAt;
  final DateTime? sentAt;
  final DateTime? readAt;
  final bool isRead;
  final bool isArchived;
  final Map<String, dynamic>? data;
  final String? imageUrl;
  final List<NotificationAction> actions;
  final String? deepLink;
  final String? groupKey;

  const PushNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    required this.priority,
    required this.createdAt,
    this.scheduledAt,
    this.sentAt,
    this.readAt,
    this.isRead = false,
    this.isArchived = false,
    this.data,
    this.imageUrl,
    required this.actions,
    this.deepLink,
    this.groupKey,
  });

  factory PushNotification.fromJson(Map<String, dynamic> json) => 
      _$PushNotificationFromJson(json);
  Map<String, dynamic> toJson() => _$PushNotificationToJson(this);

  PushNotification copyWith({
    String? id,
    String? userId,
    String? title,
    String? body,
    NotificationType? type,
    NotificationPriority? priority,
    DateTime? createdAt,
    DateTime? scheduledAt,
    DateTime? sentAt,
    DateTime? readAt,
    bool? isRead,
    bool? isArchived,
    Map<String, dynamic>? data,
    String? imageUrl,
    List<NotificationAction>? actions,
    String? deepLink,
    String? groupKey,
  }) {
    return PushNotification(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      sentAt: sentAt ?? this.sentAt,
      readAt: readAt ?? this.readAt,
      isRead: isRead ?? this.isRead,
      isArchived: isArchived ?? this.isArchived,
      data: data ?? this.data,
      imageUrl: imageUrl ?? this.imageUrl,
      actions: actions ?? this.actions,
      deepLink: deepLink ?? this.deepLink,
      groupKey: groupKey ?? this.groupKey,
    );
  }

  bool get isUnread => !isRead;
  bool get isScheduled => scheduledAt != null && sentAt == null;
  bool get isSent => sentAt != null;
  bool get isOverdue => scheduledAt != null && 
                       DateTime.now().isAfter(scheduledAt!) && 
                       sentAt == null;

  String get typeDisplayName {
    switch (type) {
      case NotificationType.appointmentReminder:
        return 'Appointment Reminder';
      case NotificationType.medicationReminder:
        return 'Medication Reminder';
      case NotificationType.vaccinationDue:
        return 'Vaccination Due';
      case NotificationType.newMessage:
        return 'New Message';
      case NotificationType.appointmentConfirmed:
        return 'Appointment Confirmed';
      case NotificationType.appointmentCancelled:
        return 'Appointment Cancelled';
      case NotificationType.paymentReceived:
        return 'Payment Received';
      case NotificationType.healthAlert:
        return 'Health Alert';
      case NotificationType.systemUpdate:
        return 'System Update';
      case NotificationType.promotionalOffer:
        return 'Special Offer';
    }
  }

  String get priorityDisplayName {
    switch (priority) {
      case NotificationPriority.low:
        return 'Low';
      case NotificationPriority.normal:
        return 'Normal';
      case NotificationPriority.high:
        return 'High';
      case NotificationPriority.urgent:
        return 'Urgent';
    }
  }
}

@JsonEnum()
enum NotificationType {
  @JsonValue('appointment_reminder')
  appointmentReminder,
  @JsonValue('medication_reminder')
  medicationReminder,
  @JsonValue('vaccination_due')
  vaccinationDue,
  @JsonValue('new_message')
  newMessage,
  @JsonValue('appointment_confirmed')
  appointmentConfirmed,
  @JsonValue('appointment_cancelled')
  appointmentCancelled,
  @JsonValue('payment_received')
  paymentReceived,
  @JsonValue('health_alert')
  healthAlert,
  @JsonValue('system_update')
  systemUpdate,
  @JsonValue('promotional_offer')
  promotionalOffer,
}

@JsonEnum()
enum NotificationPriority {
  @JsonValue('low')
  low,
  @JsonValue('normal')
  normal,
  @JsonValue('high')
  high,
  @JsonValue('urgent')
  urgent,
}

@JsonSerializable()
class NotificationAction {
  final String id;
  final String title;
  final String action;
  final bool destructive;
  final Map<String, dynamic>? data;

  const NotificationAction({
    required this.id,
    required this.title,
    required this.action,
    this.destructive = false,
    this.data,
  });

  factory NotificationAction.fromJson(Map<String, dynamic> json) => 
      _$NotificationActionFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationActionToJson(this);
}

@JsonSerializable()
class NotificationSettings {
  final String userId;
  final bool pushNotificationsEnabled;
  final bool emailNotificationsEnabled;
  final bool smsNotificationsEnabled;
  final Map<NotificationType, bool> typeSettings;
  final QuietHours? quietHours;
  final List<String> mutedConversations;
  final DateTime updatedAt;

  const NotificationSettings({
    required this.userId,
    required this.pushNotificationsEnabled,
    required this.emailNotificationsEnabled,
    required this.smsNotificationsEnabled,
    required this.typeSettings,
    this.quietHours,
    required this.mutedConversations,
    required this.updatedAt,
  });

  factory NotificationSettings.fromJson(Map<String, dynamic> json) => 
      _$NotificationSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationSettingsToJson(this);

  NotificationSettings copyWith({
    String? userId,
    bool? pushNotificationsEnabled,
    bool? emailNotificationsEnabled,
    bool? smsNotificationsEnabled,
    Map<NotificationType, bool>? typeSettings,
    QuietHours? quietHours,
    List<String>? mutedConversations,
    DateTime? updatedAt,
  }) {
    return NotificationSettings(
      userId: userId ?? this.userId,
      pushNotificationsEnabled: pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      emailNotificationsEnabled: emailNotificationsEnabled ?? this.emailNotificationsEnabled,
      smsNotificationsEnabled: smsNotificationsEnabled ?? this.smsNotificationsEnabled,
      typeSettings: typeSettings ?? this.typeSettings,
      quietHours: quietHours ?? this.quietHours,
      mutedConversations: mutedConversations ?? this.mutedConversations,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool isTypeEnabled(NotificationType type) {
    return typeSettings[type] ?? true;
  }

  bool isInQuietHours() {
    if (quietHours == null) return false;
    final now = DateTime.now();
    final currentTime = now.hour * 60 + now.minute;
    return currentTime >= quietHours!.startMinutes && 
           currentTime <= quietHours!.endMinutes;
  }
}

@JsonSerializable()
class QuietHours {
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;
  final List<int> enabledDays; // 1-7, Monday-Sunday

  const QuietHours({
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
    required this.enabledDays,
  });

  factory QuietHours.fromJson(Map<String, dynamic> json) => 
      _$QuietHoursFromJson(json);
  Map<String, dynamic> toJson() => _$QuietHoursToJson(this);

  int get startMinutes => startHour * 60 + startMinute;
  int get endMinutes => endHour * 60 + endMinute;

  String get displayText {
    final startTime = '${startHour.toString().padLeft(2, '0')}:${startMinute.toString().padLeft(2, '0')}';
    final endTime = '${endHour.toString().padLeft(2, '0')}:${endMinute.toString().padLeft(2, '0')}';
    return '$startTime - $endTime';
  }
}

@JsonSerializable()
class CreateNotificationRequest {
  final String userId;
  final String title;
  final String body;
  final NotificationType type;
  final NotificationPriority priority;
  final DateTime? scheduledAt;
  final Map<String, dynamic>? data;
  final String? imageUrl;
  final List<NotificationAction> actions;
  final String? deepLink;
  final String? groupKey;

  const CreateNotificationRequest({
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    this.priority = NotificationPriority.normal,
    this.scheduledAt,
    this.data,
    this.imageUrl,
    this.actions = const [],
    this.deepLink,
    this.groupKey,
  });

  factory CreateNotificationRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateNotificationRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateNotificationRequestToJson(this);
}

@JsonSerializable()
class NotificationBatch {
  final String id;
  final String title;
  final String description;
  final List<String> notificationIds;
  final DateTime createdAt;
  final DateTime? scheduledAt;
  final BatchStatus status;
  final int totalCount;
  final int sentCount;
  final int failedCount;

  const NotificationBatch({
    required this.id,
    required this.title,
    required this.description,
    required this.notificationIds,
    required this.createdAt,
    this.scheduledAt,
    required this.status,
    required this.totalCount,
    required this.sentCount,
    required this.failedCount,
  });

  factory NotificationBatch.fromJson(Map<String, dynamic> json) => 
      _$NotificationBatchFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationBatchToJson(this);

  double get successRate => totalCount > 0 ? sentCount / totalCount : 0.0;
  bool get isCompleted => status == BatchStatus.completed;
  bool get hasFailed => failedCount > 0;
}

@JsonEnum()
enum BatchStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('processing')
  processing,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('cancelled')
  cancelled,
}

@JsonSerializable()
class NotificationTemplate {
  final String id;
  final String name;
  final NotificationType type;
  final String titleTemplate;
  final String bodyTemplate;
  final Map<String, dynamic> defaultData;
  final List<NotificationAction> defaultActions;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NotificationTemplate({
    required this.id,
    required this.name,
    required this.type,
    required this.titleTemplate,
    required this.bodyTemplate,
    required this.defaultData,
    required this.defaultActions,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NotificationTemplate.fromJson(Map<String, dynamic> json) => 
      _$NotificationTemplateFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationTemplateToJson(this);

  String renderTitle(Map<String, dynamic> data) {
    String result = titleTemplate;
    data.forEach((key, value) {
      result = result.replaceAll('{{$key}}', value.toString());
    });
    return result;
  }

  String renderBody(Map<String, dynamic> data) {
    String result = bodyTemplate;
    data.forEach((key, value) {
      result = result.replaceAll('{{$key}}', value.toString());
    });
    return result;
  }
}

@JsonSerializable()
class NotificationStats {
  final String userId;
  final DateTime date;
  final int totalSent;
  final int totalRead;
  final int totalClicked;
  final Map<NotificationType, int> typeBreakdown;
  final double readRate;
  final double clickRate;

  const NotificationStats({
    required this.userId,
    required this.date,
    required this.totalSent,
    required this.totalRead,
    required this.totalClicked,
    required this.typeBreakdown,
    required this.readRate,
    required this.clickRate,
  });

  factory NotificationStats.fromJson(Map<String, dynamic> json) => 
      _$NotificationStatsFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationStatsToJson(this);
}
