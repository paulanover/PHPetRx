import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/notification.dart';
import '../services/api/mock_notification_service.dart';
import '../constants/api_constants.dart';

// Notifications list provider
final notificationsProvider = StateNotifierProvider<NotificationsNotifier, AsyncValue<List<PushNotification>>>((ref) {
  return NotificationsNotifier();
});

class NotificationsNotifier extends StateNotifier<AsyncValue<List<PushNotification>>> {
  NotificationsNotifier() : super(const AsyncValue.loading()) {
    loadNotifications();
  }

  Future<void> loadNotifications({
    bool unreadOnly = false,
    NotificationType? type,
    bool refresh = false,
  }) async {
    if (!refresh && state.hasValue && state.value!.isNotEmpty) {
      return; // Don't reload if we already have data
    }

    try {
      state = const AsyncValue.loading();
      
      if (kUseMockNotifications) {
        final notifications = await MockNotificationService.getNotifications(
          unreadOnly: unreadOnly,
          type: type,
        );
        state = AsyncValue.data(notifications);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error loading notifications: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshNotifications({
    bool unreadOnly = false,
    NotificationType? type,
  }) async {
    await loadNotifications(unreadOnly: unreadOnly, type: type, refresh: true);
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      if (kUseMockNotifications) {
        await MockNotificationService.markAsRead(notificationId);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }

      // Update local state
      state.whenData((notifications) {
        final updatedNotifications = notifications.map((notification) {
          if (notification.id == notificationId) {
            return notification.copyWith(
              isRead: true,
              readAt: DateTime.now(),
            );
          }
          return notification;
        }).toList();
        state = AsyncValue.data(updatedNotifications);
      });
    } catch (error) {
      print('DEBUG: Error marking notification as read: $error');
      rethrow;
    }
  }

  Future<void> markAllAsRead() async {
    try {
      if (kUseMockNotifications) {
        await MockNotificationService.markAllAsRead();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }

      // Update local state
      state.whenData((notifications) {
        final updatedNotifications = notifications.map((notification) {
          if (!notification.isRead) {
            return notification.copyWith(
              isRead: true,
              readAt: DateTime.now(),
            );
          }
          return notification;
        }).toList();
        state = AsyncValue.data(updatedNotifications);
      });
    } catch (error) {
      print('DEBUG: Error marking all notifications as read: $error');
      rethrow;
    }
  }

  Future<void> archiveNotification(String notificationId) async {
    try {
      if (kUseMockNotifications) {
        await MockNotificationService.archiveNotification(notificationId);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }

      // Update local state
      state.whenData((notifications) {
        final updatedNotifications = notifications.map((notification) {
          if (notification.id == notificationId) {
            return notification.copyWith(isArchived: true);
          }
          return notification;
        }).toList();
        state = AsyncValue.data(updatedNotifications);
      });
    } catch (error) {
      print('DEBUG: Error archiving notification: $error');
      rethrow;
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      if (kUseMockNotifications) {
        await MockNotificationService.deleteNotification(notificationId);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }

      // Update local state
      state.whenData((notifications) {
        final updatedNotifications = notifications
            .where((notification) => notification.id != notificationId)
            .toList();
        state = AsyncValue.data(updatedNotifications);
      });
    } catch (error) {
      print('DEBUG: Error deleting notification: $error');
      rethrow;
    }
  }

  Future<void> createNotification(CreateNotificationRequest request) async {
    try {
      if (kUseMockNotifications) {
        final newNotification = await MockNotificationService.createNotification(request);
        
        // Add to local state
        state.whenData((notifications) {
          state = AsyncValue.data([newNotification, ...notifications]);
        });
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error creating notification: $error');
      rethrow;
    }
  }
}

// Unread notifications count provider
final unreadNotificationsCountProvider = FutureProvider<int>((ref) async {
  if (kUseMockNotifications) {
    return await MockNotificationService.getUnreadCount();
  } else {
    // TODO: Implement real API call
    throw UnimplementedError('Real notification API not implemented yet');
  }
});

// Notification settings provider
final notificationSettingsProvider = StateNotifierProvider<NotificationSettingsNotifier, AsyncValue<NotificationSettings>>((ref) {
  return NotificationSettingsNotifier();
});

class NotificationSettingsNotifier extends StateNotifier<AsyncValue<NotificationSettings>> {
  NotificationSettingsNotifier() : super(const AsyncValue.loading()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    try {
      state = const AsyncValue.loading();
      
      if (kUseMockNotifications) {
        final settings = await MockNotificationService.getSettings();
        state = AsyncValue.data(settings);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error loading notification settings: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateSettings(NotificationSettings settings) async {
    try {
      if (kUseMockNotifications) {
        final updatedSettings = await MockNotificationService.updateSettings(settings);
        state = AsyncValue.data(updatedSettings);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real notification API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error updating notification settings: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> togglePushNotifications(bool enabled) async {
    state.whenData((settings) async {
      final updatedSettings = settings.copyWith(
        pushNotificationsEnabled: enabled,
      );
      await updateSettings(updatedSettings);
    });
  }

  Future<void> toggleNotificationType(NotificationType type, bool enabled) async {
    state.whenData((settings) async {
      final updatedTypeSettings = Map<NotificationType, bool>.from(settings.typeSettings);
      updatedTypeSettings[type] = enabled;
      
      final updatedSettings = settings.copyWith(
        typeSettings: updatedTypeSettings,
      );
      await updateSettings(updatedSettings);
    });
  }

  Future<void> updateQuietHours(QuietHours? quietHours) async {
    state.whenData((settings) async {
      final updatedSettings = settings.copyWith(
        quietHours: quietHours,
      );
      await updateSettings(updatedSettings);
    });
  }
}

// Unread notifications provider (filtered)
final unreadNotificationsProvider = Provider<AsyncValue<List<PushNotification>>>((ref) {
  final notificationsAsync = ref.watch(notificationsProvider);
  
  return notificationsAsync.when(
    data: (notifications) {
      final unreadNotifications = notifications.where((notification) => !notification.isRead).toList();
      return AsyncValue.data(unreadNotifications);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Notifications by type provider
final notificationsByTypeProvider = Provider.family<AsyncValue<List<PushNotification>>, NotificationType>((ref, type) {
  final notificationsAsync = ref.watch(notificationsProvider);
  
  return notificationsAsync.when(
    data: (notifications) {
      final filteredNotifications = notifications.where((notification) => notification.type == type).toList();
      return AsyncValue.data(filteredNotifications);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Recent notifications provider (last 24 hours)
final recentNotificationsProvider = Provider<AsyncValue<List<PushNotification>>>((ref) {
  final notificationsAsync = ref.watch(notificationsProvider);
  
  return notificationsAsync.when(
    data: (notifications) {
      final yesterday = DateTime.now().subtract(const Duration(hours: 24));
      final recentNotifications = notifications
          .where((notification) => notification.createdAt.isAfter(yesterday))
          .toList();
      return AsyncValue.data(recentNotifications);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Notification stats provider
final notificationStatsProvider = FutureProvider<NotificationStats>((ref) async {
  if (kUseMockNotifications) {
    return await MockNotificationService.getStats();
  } else {
    // TODO: Implement real API call
    throw UnimplementedError('Real notification API not implemented yet');
  }
});

// Notification templates provider
final notificationTemplatesProvider = FutureProvider<List<NotificationTemplate>>((ref) async {
  if (kUseMockNotifications) {
    return await MockNotificationService.getTemplates();
  } else {
    // TODO: Implement real API call
    throw UnimplementedError('Real notification API not implemented yet');
  }
});

// Helper providers for scheduling notifications
final appointmentReminderProvider = Provider((ref) {
  return AppointmentReminderService(ref);
});

final medicationReminderProvider = Provider((ref) {
  return MedicationReminderService(ref);
});

class AppointmentReminderService {
  final Ref ref;
  
  AppointmentReminderService(this.ref);

  Future<void> scheduleReminder({
    required String appointmentId,
    required String petName,
    required String vetName,
    required DateTime appointmentTime,
    required String appointmentType,
  }) async {
    if (kUseMockNotifications) {
      await MockNotificationService.scheduleAppointmentReminder(
        appointmentId: appointmentId,
        petName: petName,
        vetName: vetName,
        appointmentTime: appointmentTime,
        appointmentType: appointmentType,
      );
    } else {
      // TODO: Implement real API call
      throw UnimplementedError('Real notification API not implemented yet');
    }
  }
}

class MedicationReminderService {
  final Ref ref;
  
  MedicationReminderService(this.ref);

  Future<void> scheduleReminder({
    required String medicationId,
    required String petName,
    required String medicationName,
    required String dosage,
    required DateTime reminderTime,
    String? instructions,
  }) async {
    if (kUseMockNotifications) {
      await MockNotificationService.scheduleMedicationReminder(
        medicationId: medicationId,
        petName: petName,
        medicationName: medicationName,
        dosage: dosage,
        reminderTime: reminderTime,
        instructions: instructions,
      );
    } else {
      // TODO: Implement real API call
      throw UnimplementedError('Real notification API not implemented yet');
    }
  }
}
