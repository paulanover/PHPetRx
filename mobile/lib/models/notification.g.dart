// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PushNotification _$PushNotificationFromJson(Map<String, dynamic> json) =>
    PushNotification(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      priority: $enumDecode(_$NotificationPriorityEnumMap, json['priority']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      sentAt: json['sentAt'] == null
          ? null
          : DateTime.parse(json['sentAt'] as String),
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      isRead: json['isRead'] as bool? ?? false,
      isArchived: json['isArchived'] as bool? ?? false,
      data: json['data'] as Map<String, dynamic>?,
      imageUrl: json['imageUrl'] as String?,
      actions: (json['actions'] as List<dynamic>)
          .map((e) => NotificationAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      deepLink: json['deepLink'] as String?,
      groupKey: json['groupKey'] as String?,
    );

Map<String, dynamic> _$PushNotificationToJson(PushNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'body': instance.body,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'priority': _$NotificationPriorityEnumMap[instance.priority]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'sentAt': instance.sentAt?.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'isRead': instance.isRead,
      'isArchived': instance.isArchived,
      'data': instance.data,
      'imageUrl': instance.imageUrl,
      'actions': instance.actions,
      'deepLink': instance.deepLink,
      'groupKey': instance.groupKey,
    };

const _$NotificationTypeEnumMap = {
  NotificationType.appointmentReminder: 'appointment_reminder',
  NotificationType.medicationReminder: 'medication_reminder',
  NotificationType.vaccinationDue: 'vaccination_due',
  NotificationType.newMessage: 'new_message',
  NotificationType.appointmentConfirmed: 'appointment_confirmed',
  NotificationType.appointmentCancelled: 'appointment_cancelled',
  NotificationType.paymentReceived: 'payment_received',
  NotificationType.healthAlert: 'health_alert',
  NotificationType.systemUpdate: 'system_update',
  NotificationType.promotionalOffer: 'promotional_offer',
};

const _$NotificationPriorityEnumMap = {
  NotificationPriority.low: 'low',
  NotificationPriority.normal: 'normal',
  NotificationPriority.high: 'high',
  NotificationPriority.urgent: 'urgent',
};

NotificationAction _$NotificationActionFromJson(Map<String, dynamic> json) =>
    NotificationAction(
      id: json['id'] as String,
      title: json['title'] as String,
      action: json['action'] as String,
      destructive: json['destructive'] as bool? ?? false,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$NotificationActionToJson(NotificationAction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'action': instance.action,
      'destructive': instance.destructive,
      'data': instance.data,
    };

NotificationSettings _$NotificationSettingsFromJson(
        Map<String, dynamic> json) =>
    NotificationSettings(
      userId: json['userId'] as String,
      pushNotificationsEnabled: json['pushNotificationsEnabled'] as bool,
      emailNotificationsEnabled: json['emailNotificationsEnabled'] as bool,
      smsNotificationsEnabled: json['smsNotificationsEnabled'] as bool,
      typeSettings: (json['typeSettings'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry($enumDecode(_$NotificationTypeEnumMap, k), e as bool),
      ),
      quietHours: json['quietHours'] == null
          ? null
          : QuietHours.fromJson(json['quietHours'] as Map<String, dynamic>),
      mutedConversations: (json['mutedConversations'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$NotificationSettingsToJson(
        NotificationSettings instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'pushNotificationsEnabled': instance.pushNotificationsEnabled,
      'emailNotificationsEnabled': instance.emailNotificationsEnabled,
      'smsNotificationsEnabled': instance.smsNotificationsEnabled,
      'typeSettings': instance.typeSettings
          .map((k, e) => MapEntry(_$NotificationTypeEnumMap[k]!, e)),
      'quietHours': instance.quietHours,
      'mutedConversations': instance.mutedConversations,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

QuietHours _$QuietHoursFromJson(Map<String, dynamic> json) => QuietHours(
      startHour: (json['startHour'] as num).toInt(),
      startMinute: (json['startMinute'] as num).toInt(),
      endHour: (json['endHour'] as num).toInt(),
      endMinute: (json['endMinute'] as num).toInt(),
      enabledDays: (json['enabledDays'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$QuietHoursToJson(QuietHours instance) =>
    <String, dynamic>{
      'startHour': instance.startHour,
      'startMinute': instance.startMinute,
      'endHour': instance.endHour,
      'endMinute': instance.endMinute,
      'enabledDays': instance.enabledDays,
    };

CreateNotificationRequest _$CreateNotificationRequestFromJson(
        Map<String, dynamic> json) =>
    CreateNotificationRequest(
      userId: json['userId'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      priority: $enumDecodeNullable(
              _$NotificationPriorityEnumMap, json['priority']) ??
          NotificationPriority.normal,
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      data: json['data'] as Map<String, dynamic>?,
      imageUrl: json['imageUrl'] as String?,
      actions: (json['actions'] as List<dynamic>?)
              ?.map(
                  (e) => NotificationAction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      deepLink: json['deepLink'] as String?,
      groupKey: json['groupKey'] as String?,
    );

Map<String, dynamic> _$CreateNotificationRequestToJson(
        CreateNotificationRequest instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'title': instance.title,
      'body': instance.body,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'priority': _$NotificationPriorityEnumMap[instance.priority]!,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'data': instance.data,
      'imageUrl': instance.imageUrl,
      'actions': instance.actions,
      'deepLink': instance.deepLink,
      'groupKey': instance.groupKey,
    };

NotificationBatch _$NotificationBatchFromJson(Map<String, dynamic> json) =>
    NotificationBatch(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      notificationIds: (json['notificationIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      status: $enumDecode(_$BatchStatusEnumMap, json['status']),
      totalCount: (json['totalCount'] as num).toInt(),
      sentCount: (json['sentCount'] as num).toInt(),
      failedCount: (json['failedCount'] as num).toInt(),
    );

Map<String, dynamic> _$NotificationBatchToJson(NotificationBatch instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'notificationIds': instance.notificationIds,
      'createdAt': instance.createdAt.toIso8601String(),
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'status': _$BatchStatusEnumMap[instance.status]!,
      'totalCount': instance.totalCount,
      'sentCount': instance.sentCount,
      'failedCount': instance.failedCount,
    };

const _$BatchStatusEnumMap = {
  BatchStatus.pending: 'pending',
  BatchStatus.processing: 'processing',
  BatchStatus.completed: 'completed',
  BatchStatus.failed: 'failed',
  BatchStatus.cancelled: 'cancelled',
};

NotificationTemplate _$NotificationTemplateFromJson(
        Map<String, dynamic> json) =>
    NotificationTemplate(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      titleTemplate: json['titleTemplate'] as String,
      bodyTemplate: json['bodyTemplate'] as String,
      defaultData: json['defaultData'] as Map<String, dynamic>,
      defaultActions: (json['defaultActions'] as List<dynamic>)
          .map((e) => NotificationAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$NotificationTemplateToJson(
        NotificationTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'titleTemplate': instance.titleTemplate,
      'bodyTemplate': instance.bodyTemplate,
      'defaultData': instance.defaultData,
      'defaultActions': instance.defaultActions,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

NotificationStats _$NotificationStatsFromJson(Map<String, dynamic> json) =>
    NotificationStats(
      userId: json['userId'] as String,
      date: DateTime.parse(json['date'] as String),
      totalSent: (json['totalSent'] as num).toInt(),
      totalRead: (json['totalRead'] as num).toInt(),
      totalClicked: (json['totalClicked'] as num).toInt(),
      typeBreakdown: (json['typeBreakdown'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            $enumDecode(_$NotificationTypeEnumMap, k), (e as num).toInt()),
      ),
      readRate: (json['readRate'] as num).toDouble(),
      clickRate: (json['clickRate'] as num).toDouble(),
    );

Map<String, dynamic> _$NotificationStatsToJson(NotificationStats instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'date': instance.date.toIso8601String(),
      'totalSent': instance.totalSent,
      'totalRead': instance.totalRead,
      'totalClicked': instance.totalClicked,
      'typeBreakdown': instance.typeBreakdown
          .map((k, e) => MapEntry(_$NotificationTypeEnumMap[k]!, e)),
      'readRate': instance.readRate,
      'clickRate': instance.clickRate,
    };
