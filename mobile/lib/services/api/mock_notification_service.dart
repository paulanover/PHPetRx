import '../../../models/notification.dart';

class MockNotificationService {
  static final List<PushNotification> _notifications = [
    PushNotification(
      id: '1',
      userId: 'demo-user',
      title: 'Appointment Reminder',
      body: 'Don\'t forget about Buddy\'s checkup appointment tomorrow at 2:00 PM with Dr. Sarah Johnson.',
      type: NotificationType.appointmentReminder,
      priority: NotificationPriority.high,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      scheduledAt: DateTime.now().add(const Duration(hours: 22)),
      isRead: false,
      actions: [
        NotificationAction(
          id: 'view_appointment',
          title: 'View Details',
          action: 'view_appointment',
          data: {'appointmentId': '1'},
        ),
        NotificationAction(
          id: 'reschedule',
          title: 'Reschedule',
          action: 'reschedule_appointment',
          data: {'appointmentId': '1'},
        ),
      ],
      deepLink: '/appointments/1',
      data: {
        'appointmentId': '1',
        'petId': '1',
        'vetId': '1',
        'appointmentTime': '14:00',
      },
    ),
    PushNotification(
      id: '2',
      userId: 'demo-user',
      title: 'Medication Reminder',
      body: 'Time to give Max his Apoquel medication (5.4mg). Don\'t forget to give it with food!',
      type: NotificationType.medicationReminder,
      priority: NotificationPriority.normal,
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
      scheduledAt: DateTime.now().subtract(const Duration(minutes: 30)),
      sentAt: DateTime.now().subtract(const Duration(minutes: 30)),
      isRead: false,
      actions: [
        NotificationAction(
          id: 'mark_given',
          title: 'Mark as Given',
          action: 'mark_medication_given',
          data: {'medicationId': 'med_4'},
        ),
        NotificationAction(
          id: 'snooze',
          title: 'Remind Later',
          action: 'snooze_medication',
          data: {'medicationId': 'med_4', 'snoozeMinutes': 30},
        ),
      ],
      deepLink: '/medical-records?petId=3',
      data: {
        'medicationId': 'med_4',
        'petId': '3',
        'dosage': '5.4mg',
        'instructions': 'Give with food',
      },
    ),
    PushNotification(
      id: '3',
      userId: 'demo-user',
      title: 'Vaccination Due Soon',
      body: 'Buddy\'s DHPP vaccination is due in 7 days. Schedule an appointment to keep him protected.',
      type: NotificationType.vaccinationDue,
      priority: NotificationPriority.high,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      scheduledAt: DateTime.now().subtract(const Duration(days: 1)),
      sentAt: DateTime.now().subtract(const Duration(days: 1)),
      readAt: DateTime.now().subtract(const Duration(hours: 6)),
      isRead: true,
      actions: [
        NotificationAction(
          id: 'schedule_appointment',
          title: 'Schedule Now',
          action: 'schedule_vaccination',
          data: {'petId': '1', 'vaccinationType': 'DHPP'},
        ),
        NotificationAction(
          id: 'view_records',
          title: 'View Records',
          action: 'view_vaccination_records',
          data: {'petId': '1'},
        ),
      ],
      deepLink: '/book-appointment/1?petId=1',
      data: {
        'petId': '1',
        'vaccinationType': 'DHPP',
        'dueDate': DateTime.now().add(const Duration(days: 7)).toIso8601String(),
      },
    ),
    PushNotification(
      id: '4',
      userId: 'demo-user',
      title: 'New Message from Dr. Johnson',
      body: 'Great to hear Buddy is feeling better! Continue the ear drops for 2 more days...',
      type: NotificationType.newMessage,
      priority: NotificationPriority.normal,
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
      scheduledAt: DateTime.now().subtract(const Duration(minutes: 45)),
      sentAt: DateTime.now().subtract(const Duration(minutes: 45)),
      isRead: false,
      actions: [
        NotificationAction(
          id: 'reply',
          title: 'Reply',
          action: 'reply_message',
          data: {'conversationId': '1'},
        ),
        NotificationAction(
          id: 'view_conversation',
          title: 'View Chat',
          action: 'view_conversation',
          data: {'conversationId': '1'},
        ),
      ],
      deepLink: '/chat/1',
      data: {
        'conversationId': '1',
        'messageId': 'msg_4',
        'senderId': '1',
        'senderName': 'Dr. Sarah Johnson',
      },
    ),
    PushNotification(
      id: '5',
      userId: 'demo-user',
      title: 'Payment Confirmed',
      body: 'Your payment of \$81.00 for Luna\'s dental cleaning has been processed successfully.',
      type: NotificationType.paymentReceived,
      priority: NotificationPriority.normal,
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      scheduledAt: DateTime.now().subtract(const Duration(hours: 4)),
      sentAt: DateTime.now().subtract(const Duration(hours: 4)),
      readAt: DateTime.now().subtract(const Duration(hours: 3)),
      isRead: true,
      actions: [
        NotificationAction(
          id: 'view_receipt',
          title: 'View Receipt',
          action: 'view_payment_receipt',
          data: {'paymentId': '2'},
        ),
      ],
      deepLink: '/payments/2',
      data: {
        'paymentId': '2',
        'amount': 81.00,
        'appointmentId': '2',
        'petId': '2',
      },
    ),
    PushNotification(
      id: '6',
      userId: 'demo-user',
      title: 'Health Alert',
      body: 'Max\'s allergy medication (Apoquel) prescription will expire in 3 days. Contact your vet for a refill.',
      type: NotificationType.healthAlert,
      priority: NotificationPriority.high,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      scheduledAt: DateTime.now().subtract(const Duration(hours: 8)),
      sentAt: DateTime.now().subtract(const Duration(hours: 8)),
      isRead: false,
      actions: [
        NotificationAction(
          id: 'contact_vet',
          title: 'Contact Vet',
          action: 'contact_vet',
          data: {'vetId': '3', 'petId': '3'},
        ),
        NotificationAction(
          id: 'view_medication',
          title: 'View Details',
          action: 'view_medication',
          data: {'medicationId': 'med_4'},
        ),
      ],
      deepLink: '/chat/3',
      data: {
        'medicationId': 'med_4',
        'petId': '3',
        'vetId': '3',
        'expiryDate': DateTime.now().add(const Duration(days: 3)).toIso8601String(),
      },
    ),
  ];

  static NotificationSettings _userSettings = NotificationSettings(
    userId: 'demo-user',
    pushNotificationsEnabled: true,
    emailNotificationsEnabled: true,
    smsNotificationsEnabled: false,
    typeSettings: {
      NotificationType.appointmentReminder: true,
      NotificationType.medicationReminder: true,
      NotificationType.vaccinationDue: true,
      NotificationType.newMessage: true,
      NotificationType.appointmentConfirmed: true,
      NotificationType.appointmentCancelled: true,
      NotificationType.paymentReceived: true,
      NotificationType.healthAlert: true,
      NotificationType.systemUpdate: false,
      NotificationType.promotionalOffer: false,
    },
    quietHours: QuietHours(
      startHour: 22,
      startMinute: 0,
      endHour: 8,
      endMinute: 0,
      enabledDays: [1, 2, 3, 4, 5, 6, 7], // All days
    ),
    mutedConversations: [],
    updatedAt: DateTime.now().subtract(const Duration(days: 7)),
  );

  static final List<NotificationTemplate> _templates = [
    NotificationTemplate(
      id: 'appointment_reminder',
      name: 'Appointment Reminder',
      type: NotificationType.appointmentReminder,
      titleTemplate: 'Appointment Reminder',
      bodyTemplate: 'Don\'t forget about {{petName}}\'s {{appointmentType}} appointment {{timeDescription}} with {{vetName}}.',
      defaultData: {},
      defaultActions: [
        NotificationAction(
          id: 'view_appointment',
          title: 'View Details',
          action: 'view_appointment',
        ),
        NotificationAction(
          id: 'reschedule',
          title: 'Reschedule',
          action: 'reschedule_appointment',
        ),
      ],
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    NotificationTemplate(
      id: 'medication_reminder',
      name: 'Medication Reminder',
      type: NotificationType.medicationReminder,
      titleTemplate: 'Medication Reminder',
      bodyTemplate: 'Time to give {{petName}} {{medicationName}} ({{dosage}}). {{instructions}}',
      defaultData: {},
      defaultActions: [
        NotificationAction(
          id: 'mark_given',
          title: 'Mark as Given',
          action: 'mark_medication_given',
        ),
        NotificationAction(
          id: 'snooze',
          title: 'Remind Later',
          action: 'snooze_medication',
        ),
      ],
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  static Future<List<PushNotification>> getNotifications({
    bool unreadOnly = false,
    NotificationType? type,
    int limit = 50,
    int offset = 0,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    var filtered = List<PushNotification>.from(_notifications);
    
    if (unreadOnly) {
      filtered = filtered.where((notification) => !notification.isRead).toList();
    }
    
    if (type != null) {
      filtered = filtered.where((notification) => notification.type == type).toList();
    }
    
    // Sort by creation date (newest first)
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    // Apply pagination
    final start = offset;
    final end = (offset + limit).clamp(0, filtered.length);
    
    if (start >= filtered.length) {
      return [];
    }
    
    filtered = filtered.sublist(start, end);
    
    print('DEBUG: MockNotificationService.getNotifications');
    print('DEBUG: Filters - unreadOnly: $unreadOnly, type: $type');
    print('DEBUG: Returning ${filtered.length} notifications');
    
    return filtered;
  }

  static Future<PushNotification> getNotification(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final notification = _notifications.firstWhere(
      (notification) => notification.id == id,
      orElse: () => throw Exception('Notification not found'),
    );
    
    return notification;
  }

  static Future<int> getUnreadCount() async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    return _notifications.where((notification) => !notification.isRead).length;
  }

  static Future<PushNotification> createNotification(CreateNotificationRequest request) async {
    print('DEBUG: MockNotificationService.createNotification called');
    print('DEBUG: Title: ${request.title}');
    print('DEBUG: Type: ${request.type}');
    
    await Future.delayed(const Duration(milliseconds: 600));
    
    final newNotification = PushNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: request.userId,
      title: request.title,
      body: request.body,
      type: request.type,
      priority: request.priority,
      createdAt: DateTime.now(),
      scheduledAt: request.scheduledAt,
      sentAt: request.scheduledAt == null ? DateTime.now() : null,
      isRead: false,
      data: request.data,
      imageUrl: request.imageUrl,
      actions: request.actions,
      deepLink: request.deepLink,
      groupKey: request.groupKey,
    );
    
    _notifications.insert(0, newNotification);
    
    print('DEBUG: Notification created: ${newNotification.id}');
    
    // Simulate sending if not scheduled
    if (request.scheduledAt == null) {
      _simulateNotificationDelivery(newNotification);
    }
    
    return newNotification;
  }

  static Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final index = _notifications.indexWhere((notification) => notification.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(
        isRead: true,
        readAt: DateTime.now(),
      );
    }
  }

  static Future<void> markAllAsRead() async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    for (int i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(
          isRead: true,
          readAt: DateTime.now(),
        );
      }
    }
  }

  static Future<void> archiveNotification(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final index = _notifications.indexWhere((notification) => notification.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(
        isArchived: true,
      );
    }
  }

  static Future<void> deleteNotification(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    _notifications.removeWhere((notification) => notification.id == notificationId);
  }

  static Future<NotificationSettings> getSettings() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return _userSettings;
  }

  static Future<NotificationSettings> updateSettings(NotificationSettings settings) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    _userSettings = settings.copyWith(updatedAt: DateTime.now());
    
    print('DEBUG: Notification settings updated');
    print('DEBUG: Push enabled: ${_userSettings.pushNotificationsEnabled}');
    
    return _userSettings;
  }

  static Future<List<NotificationTemplate>> getTemplates() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return List<NotificationTemplate>.from(_templates);
  }

  static Future<void> scheduleAppointmentReminder({
    required String appointmentId,
    required String petName,
    required String vetName,
    required DateTime appointmentTime,
    required String appointmentType,
  }) async {
    // Schedule notification 24 hours before appointment
    final reminderTime = appointmentTime.subtract(const Duration(hours: 24));
    
    if (reminderTime.isAfter(DateTime.now())) {
      final request = CreateNotificationRequest(
        userId: 'demo-user',
        title: 'Appointment Reminder',
        body: 'Don\'t forget about $petName\'s $appointmentType appointment tomorrow at ${_formatTime(appointmentTime)} with $vetName.',
        type: NotificationType.appointmentReminder,
        priority: NotificationPriority.high,
        scheduledAt: reminderTime,
        actions: [
          NotificationAction(
            id: 'view_appointment',
            title: 'View Details',
            action: 'view_appointment',
            data: {'appointmentId': appointmentId},
          ),
          NotificationAction(
            id: 'reschedule',
            title: 'Reschedule',
            action: 'reschedule_appointment',
            data: {'appointmentId': appointmentId},
          ),
        ],
        deepLink: '/appointments/$appointmentId',
        data: {
          'appointmentId': appointmentId,
          'appointmentTime': appointmentTime.toIso8601String(),
        },
      );
      
      await createNotification(request);
    }
  }

  static Future<void> scheduleMedicationReminder({
    required String medicationId,
    required String petName,
    required String medicationName,
    required String dosage,
    required DateTime reminderTime,
    required String? instructions,
  }) async {
    final request = CreateNotificationRequest(
      userId: 'demo-user',
      title: 'Medication Reminder',
      body: 'Time to give $petName $medicationName ($dosage).${instructions != null ? ' $instructions' : ''}',
      type: NotificationType.medicationReminder,
      priority: NotificationPriority.normal,
      scheduledAt: reminderTime,
      actions: [
        NotificationAction(
          id: 'mark_given',
          title: 'Mark as Given',
          action: 'mark_medication_given',
          data: {'medicationId': medicationId},
        ),
        NotificationAction(
          id: 'snooze',
          title: 'Remind Later',
          action: 'snooze_medication',
          data: {'medicationId': medicationId, 'snoozeMinutes': 30},
        ),
      ],
      deepLink: '/medical-records?medicationId=$medicationId',
      data: {
        'medicationId': medicationId,
        'dosage': dosage,
        'instructions': instructions,
      },
    );
    
    await createNotification(request);
  }

  static Future<void> sendVaccinationDueNotification({
    required String petId,
    required String petName,
    required String vaccinationType,
    required DateTime dueDate,
  }) async {
    final daysUntilDue = dueDate.difference(DateTime.now()).inDays;
    final timeDescription = daysUntilDue <= 0 
        ? 'is overdue'
        : daysUntilDue == 1 
            ? 'is due tomorrow'
            : 'is due in $daysUntilDue days';
    
    final request = CreateNotificationRequest(
      userId: 'demo-user',
      title: 'Vaccination Due${daysUntilDue <= 0 ? ' - Overdue' : ' Soon'}',
      body: '$petName\'s $vaccinationType vaccination $timeDescription. Schedule an appointment to keep them protected.',
      type: NotificationType.vaccinationDue,
      priority: daysUntilDue <= 0 ? NotificationPriority.urgent : NotificationPriority.high,
      actions: [
        NotificationAction(
          id: 'schedule_appointment',
          title: 'Schedule Now',
          action: 'schedule_vaccination',
          data: {'petId': petId, 'vaccinationType': vaccinationType},
        ),
        NotificationAction(
          id: 'view_records',
          title: 'View Records',
          action: 'view_vaccination_records',
          data: {'petId': petId},
        ),
      ],
      deepLink: '/book-appointment/1?petId=$petId',
      data: {
        'petId': petId,
        'vaccinationType': vaccinationType,
        'dueDate': dueDate.toIso8601String(),
      },
    );
    
    await createNotification(request);
  }

  static Future<NotificationStats> getStats({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final start = startDate ?? DateTime.now().subtract(const Duration(days: 30));
    final end = endDate ?? DateTime.now();
    
    final filteredNotifications = _notifications.where((notification) =>
        notification.createdAt.isAfter(start) && 
        notification.createdAt.isBefore(end)).toList();
    
    final totalSent = filteredNotifications.length;
    final totalRead = filteredNotifications.where((n) => n.isRead).length;
    final totalClicked = filteredNotifications.where((n) => n.data?['clicked'] == true).length;
    
    final typeBreakdown = <NotificationType, int>{};
    for (final notification in filteredNotifications) {
      typeBreakdown[notification.type] = (typeBreakdown[notification.type] ?? 0) + 1;
    }
    
    return NotificationStats(
      userId: 'demo-user',
      date: DateTime.now(),
      totalSent: totalSent,
      totalRead: totalRead,
      totalClicked: totalClicked,
      typeBreakdown: typeBreakdown,
      readRate: totalSent > 0 ? totalRead / totalSent : 0.0,
      clickRate: totalSent > 0 ? totalClicked / totalSent : 0.0,
    );
  }

  // Helper methods
  static String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  static void _simulateNotificationDelivery(PushNotification notification) {
    // Simulate notification delivery and user interaction
    Future.delayed(const Duration(seconds: 2), () {
      print('DEBUG: Notification delivered: ${notification.title}');
      
      // Simulate user clicking notification (30% chance)
      if (DateTime.now().millisecond % 10 < 3) {
        Future.delayed(const Duration(seconds: 5), () {
          final index = _notifications.indexWhere((n) => n.id == notification.id);
          if (index != -1) {
            _notifications[index] = _notifications[index].copyWith(
              data: {...?_notifications[index].data, 'clicked': true},
            );
          }
        });
      }
    });
  }

  // Demo method to create sample notifications
  static Future<void> createSampleNotifications() async {
    // Create a medication reminder for testing
    await scheduleMedicationReminder(
      medicationId: 'med_demo',
      petName: 'Buddy',
      medicationName: 'Heartgard Plus',
      dosage: '1 tablet',
      reminderTime: DateTime.now().add(const Duration(minutes: 2)),
      instructions: 'Give with food',
    );
    
    // Create a vaccination due notification
    await sendVaccinationDueNotification(
      petId: '1',
      petName: 'Buddy',
      vaccinationType: 'Rabies',
      dueDate: DateTime.now().add(const Duration(days: 5)),
    );
  }
}
