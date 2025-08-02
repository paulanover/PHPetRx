import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pet_health.dart';
import '../services/api/mock_pet_health_service.dart';
import '../constants/api_constants.dart';

// Pet health profile provider
final petHealthProfileProvider = StateNotifierProvider.family<PetHealthProfileNotifier, AsyncValue<PetHealthProfile?>, String>((ref, petId) {
  return PetHealthProfileNotifier(petId);
});

class PetHealthProfileNotifier extends StateNotifier<AsyncValue<PetHealthProfile?>> {
  final String petId;

  PetHealthProfileNotifier(this.petId) : super(const AsyncValue.loading()) {
    loadHealthProfile();
  }

  Future<void> loadHealthProfile() async {
    try {
      state = const AsyncValue.loading();
      
      if (kUseMockPetHealth) {
        final profile = await MockPetHealthService.getHealthProfile(petId);
        state = AsyncValue.data(profile);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error loading pet health profile: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshHealthProfile() async {
    await loadHealthProfile();
  }

  Future<void> addWeightRecord(CreateWeightRecordRequest request) async {
    try {
      if (kUseMockPetHealth) {
        await MockPetHealthService.addWeightRecord(request);
        // Refresh the profile to get updated weight data
        await loadHealthProfile();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error adding weight record: $error');
      rethrow;
    }
  }

  Future<void> resolveHealthAlert(String alertId) async {
    try {
      if (kUseMockPetHealth) {
        await MockPetHealthService.resolveHealthAlert(alertId);
        // Refresh the profile to get updated alerts
        await loadHealthProfile();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error resolving health alert: $error');
      rethrow;
    }
  }
}

// Pet photos provider
final petPhotosProvider = StateNotifierProvider.family<PetPhotosNotifier, AsyncValue<List<PetPhoto>>, String>((ref, petId) {
  return PetPhotosNotifier(petId);
});

class PetPhotosNotifier extends StateNotifier<AsyncValue<List<PetPhoto>>> {
  final String petId;

  PetPhotosNotifier(this.petId) : super(const AsyncValue.loading()) {
    loadPhotos();
  }

  Future<void> loadPhotos({PhotoType? type}) async {
    try {
      state = const AsyncValue.loading();
      
      if (kUseMockPetHealth) {
        final photos = await MockPetHealthService.getPetPhotos(petId, type: type);
        state = AsyncValue.data(photos);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error loading pet photos: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshPhotos({PhotoType? type}) async {
    await loadPhotos(type: type);
  }

  Future<void> uploadPhoto({
    required String url,
    String? caption,
    List<String> tags = const [],
    PhotoType type = PhotoType.general,
    bool isPrimary = false,
  }) async {
    try {
      if (kUseMockPetHealth) {
        await MockPetHealthService.uploadPhoto(
          petId: petId,
          url: url,
          caption: caption,
          tags: tags,
          type: type,
          isPrimary: isPrimary,
        );
        // Refresh photos to include the new one
        await loadPhotos();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error uploading photo: $error');
      rethrow;
    }
  }
}

// Care reminders provider
final careRemindersProvider = StateNotifierProvider.family<CareRemindersNotifier, AsyncValue<List<CareReminder>>, String>((ref, petId) {
  return CareRemindersNotifier(petId);
});

class CareRemindersNotifier extends StateNotifier<AsyncValue<List<CareReminder>>> {
  final String petId;

  CareRemindersNotifier(this.petId) : super(const AsyncValue.loading()) {
    loadReminders();
  }

  Future<void> loadReminders({bool overdueOnly = false}) async {
    try {
      state = const AsyncValue.loading();
      
      if (kUseMockPetHealth) {
        final reminders = await MockPetHealthService.getCareReminders(petId, overdueOnly: overdueOnly);
        state = AsyncValue.data(reminders);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error loading care reminders: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshReminders({bool overdueOnly = false}) async {
    await loadReminders(overdueOnly: overdueOnly);
  }

  Future<void> createReminder(CreateCareReminderRequest request) async {
    try {
      if (kUseMockPetHealth) {
        await MockPetHealthService.createCareReminder(request);
        // Refresh reminders to include the new one
        await loadReminders();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error creating care reminder: $error');
      rethrow;
    }
  }

  Future<void> completeReminder(String reminderId) async {
    try {
      if (kUseMockPetHealth) {
        await MockPetHealthService.completeCareReminder(reminderId);
        // Refresh reminders to update the list
        await loadReminders();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error completing care reminder: $error');
      rethrow;
    }
  }
}

// Activity logs provider
final petActivityLogsProvider = StateNotifierProvider.family<PetActivityLogsNotifier, AsyncValue<List<PetActivityLog>>, String>((ref, petId) {
  return PetActivityLogsNotifier(petId);
});

class PetActivityLogsNotifier extends StateNotifier<AsyncValue<List<PetActivityLog>>> {
  final String petId;

  PetActivityLogsNotifier(this.petId) : super(const AsyncValue.loading()) {
    loadActivityLogs();
  }

  Future<void> loadActivityLogs({
    ActivityType? type,
    DateTime? startDate,
    DateTime? endDate,
    int limit = 50,
  }) async {
    try {
      state = const AsyncValue.loading();
      
      if (kUseMockPetHealth) {
        final logs = await MockPetHealthService.getActivityLogs(
          petId,
          type: type,
          startDate: startDate,
          endDate: endDate,
          limit: limit,
        );
        state = AsyncValue.data(logs);
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error loading activity logs: $error');
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshActivityLogs({
    ActivityType? type,
    DateTime? startDate,
    DateTime? endDate,
    int limit = 50,
  }) async {
    await loadActivityLogs(
      type: type,
      startDate: startDate,
      endDate: endDate,
      limit: limit,
    );
  }

  Future<void> logActivity(CreateActivityLogRequest request) async {
    try {
      if (kUseMockPetHealth) {
        await MockPetHealthService.logActivity(request);
        // Refresh logs to include the new one
        await loadActivityLogs();
      } else {
        // TODO: Implement real API call
        throw UnimplementedError('Real pet health API not implemented yet');
      }
    } catch (error) {
      print('DEBUG: Error logging activity: $error');
      rethrow;
    }
  }
}

// Overdue reminders provider (across all pets)
final overdueRemindersProvider = FutureProvider<List<CareReminder>>((ref) async {
  // This would typically get reminders for all user's pets
  // For now, we'll get reminders for the demo pets
  final petIds = ['1', '2', '3'];
  final List<CareReminder> allOverdueReminders = [];
  
  for (final petId in petIds) {
    if (kUseMockPetHealth) {
      final reminders = await MockPetHealthService.getCareReminders(petId, overdueOnly: true);
      allOverdueReminders.addAll(reminders);
    }
  }
  
  allOverdueReminders.sort((a, b) => a.dueDate.compareTo(b.dueDate));
  return allOverdueReminders;
});

// Health summary provider
final petHealthSummaryProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, petId) async {
  if (kUseMockPetHealth) {
    return await MockPetHealthService.getHealthSummary(petId);
  } else {
    // TODO: Implement real API call
    throw UnimplementedError('Real pet health API not implemented yet');
  }
});

// Primary photo provider
final petPrimaryPhotoProvider = Provider.family<AsyncValue<PetPhoto?>, String>((ref, petId) {
  final photosAsync = ref.watch(petPhotosProvider(petId));
  
  return photosAsync.when(
    data: (photos) {
      final primaryPhoto = photos.where((photo) => photo.isPrimary).firstOrNull;
      return AsyncValue.data(primaryPhoto);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Recent activity provider
final recentPetActivityProvider = Provider.family<AsyncValue<List<PetActivityLog>>, String>((ref, petId) {
  final logsAsync = ref.watch(petActivityLogsProvider(petId));
  
  return logsAsync.when(
    data: (logs) {
      final recentLogs = logs.take(5).toList();
      return AsyncValue.data(recentLogs);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Health alerts provider
final petHealthAlertsProvider = Provider.family<AsyncValue<List<HealthAlert>>, String>((ref, petId) {
  final profileAsync = ref.watch(petHealthProfileProvider(petId));
  
  return profileAsync.when(
    data: (profile) {
      final alerts = profile?.activeAlerts ?? [];
      return AsyncValue.data(alerts);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Weight trend provider
final petWeightTrendProvider = Provider.family<AsyncValue<List<WeightRecord>>, String>((ref, petId) {
  final profileAsync = ref.watch(petHealthProfileProvider(petId));
  
  return profileAsync.when(
    data: (profile) {
      final weightHistory = profile?.weightHistory ?? [];
      // Return last 10 weight records for trend analysis
      final trendData = weightHistory.take(10).toList();
      return AsyncValue.data(trendData);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Due soon reminders provider
final dueSoonRemindersProvider = Provider.family<AsyncValue<List<CareReminder>>, String>((ref, petId) {
  final remindersAsync = ref.watch(careRemindersProvider(petId));
  
  return remindersAsync.when(
    data: (reminders) {
      final dueSoon = reminders.where((reminder) => 
          reminder.isDueSoon && !reminder.isOverdue).toList();
      return AsyncValue.data(dueSoon);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stackTrace) => AsyncValue.error(error, stackTrace),
  );
});

// Helper extension for nullable firstOrNull
extension IterableExtension<T> on Iterable<T> {
  T? get firstOrNull {
    return isEmpty ? null : first;
  }
}
