import '../../../models/pet_health.dart';
import '../../../models/medical_record.dart';

class MockPetHealthService {
  static final List<PetHealthProfile> _healthProfiles = [
    PetHealthProfile(
      id: 'health_1',
      petId: '1',
      currentWeight: 28.5,
      idealWeight: 26.0,
      bodyConditionScore: '6',
      allergies: ['Chicken', 'Beef'],
      chronicConditions: ['Hip Dysplasia'],
      currentMedications: ['Heartgard Plus', 'Glucosamine'],
      lastVetVisit: DateTime.now().subtract(const Duration(days: 45)),
      nextVetVisit: DateTime.now().add(const Duration(days: 90)),
      vitalHistory: [
        VitalSigns(
          weight: 28.5,
          temperature: 101.2,
          bloodPressure: '140/90 mmHg',
          heartRate: '85 bpm',
          respiratoryRate: '22 rpm',
          measuredAt: DateTime.now().subtract(const Duration(days: 45)),
        ),
        VitalSigns(
          weight: 29.0,
          temperature: 101.5,
          bloodPressure: '145/95 mmHg',
          heartRate: '88 bpm',
          respiratoryRate: '24 rpm',
          measuredAt: DateTime.now().subtract(const Duration(days: 30)),
        ),
      ],
      weightHistory: [
        WeightRecord(
          id: 'weight_1',
          petId: '1',
          weight: 28.5,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 7)),
          notes: 'Weekly weigh-in',
          recordedBy: 'owner',
        ),
        WeightRecord(
          id: 'weight_2',
          petId: '1',
          weight: 29.0,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 14)),
          notes: 'Post-holiday weight check',
          recordedBy: 'owner',
        ),
        WeightRecord(
          id: 'weight_3',
          petId: '1',
          weight: 29.2,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 30)),
          notes: 'Vet visit weigh-in',
          recordedBy: 'vet',
        ),
      ],
      overallStatus: HealthStatus.good,
      activeAlerts: [
        HealthAlert(
          id: 'alert_1',
          petId: '1',
          type: AlertType.weight,
          severity: AlertSeverity.medium,
          title: 'Weight Management',
          description: 'Buddy is slightly overweight. Consider reducing portion sizes and increasing exercise.',
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          recommendedActions: [
            'Reduce daily food portion by 10%',
            'Add 15 minutes to daily walks',
            'Monitor weight weekly',
            'Schedule vet consultation if no improvement in 4 weeks',
          ],
          data: {
            'currentWeight': 28.5,
            'idealWeight': 26.0,
            'overweightPercentage': 9.6,
          },
        ),
        HealthAlert(
          id: 'alert_2',
          petId: '1',
          type: AlertType.vaccination,
          severity: AlertSeverity.high,
          title: 'Vaccination Due',
          description: 'DHPP vaccination is due in 5 days. Schedule an appointment soon.',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          recommendedActions: [
            'Schedule vaccination appointment',
            'Bring vaccination records',
            'Monitor for any reactions after vaccination',
          ],
          data: {
            'vaccinationType': 'DHPP',
            'dueDate': DateTime.now().add(const Duration(days: 5)).toIso8601String(),
            'lastVaccination': DateTime.now().subtract(const Duration(days: 360)).toIso8601String(),
          },
        ),
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    PetHealthProfile(
      id: 'health_2',
      petId: '2',
      currentWeight: 4.2,
      idealWeight: 4.5,
      bodyConditionScore: '4',
      allergies: ['Fish'],
      chronicConditions: [],
      currentMedications: ['Dental treats'],
      lastVetVisit: DateTime.now().subtract(const Duration(days: 30)),
      nextVetVisit: DateTime.now().add(const Duration(days: 150)),
      vitalHistory: [
        VitalSigns(
          weight: 4.2,
          temperature: 101.8,
          bloodPressure: '120/80 mmHg',
          heartRate: '120 bpm',
          respiratoryRate: '28 rpm',
          measuredAt: DateTime.now().subtract(const Duration(days: 30)),
        ),
      ],
      weightHistory: [
        WeightRecord(
          id: 'weight_4',
          petId: '2',
          weight: 4.2,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 5)),
          notes: 'Post-dental cleaning weight',
          recordedBy: 'vet',
        ),
        WeightRecord(
          id: 'weight_5',
          petId: '2',
          weight: 4.3,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 35)),
          notes: 'Pre-dental cleaning weight',
          recordedBy: 'vet',
        ),
      ],
      overallStatus: HealthStatus.excellent,
      activeAlerts: [],
      createdAt: DateTime.now().subtract(const Duration(days: 200)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    PetHealthProfile(
      id: 'health_3',
      petId: '3',
      currentWeight: 6.8,
      idealWeight: 7.0,
      bodyConditionScore: '4',
      allergies: ['Pollen', 'Dust mites'],
      chronicConditions: ['Skin allergies'],
      currentMedications: ['Apoquel 5.4mg'],
      lastVetVisit: DateTime.now().subtract(const Duration(days: 21)),
      nextVetVisit: DateTime.now().add(const Duration(days: 60)),
      vitalHistory: [
        VitalSigns(
          weight: 6.8,
          temperature: 101.0,
          bloodPressure: '130/85 mmHg',
          heartRate: '95 bpm',
          respiratoryRate: '26 rpm',
          measuredAt: DateTime.now().subtract(const Duration(days: 21)),
        ),
      ],
      weightHistory: [
        WeightRecord(
          id: 'weight_6',
          petId: '3',
          weight: 6.8,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 10)),
          notes: 'Allergy treatment follow-up',
          recordedBy: 'owner',
        ),
        WeightRecord(
          id: 'weight_7',
          petId: '3',
          weight: 6.9,
          unit: 'kg',
          date: DateTime.now().subtract(const Duration(days: 25)),
          notes: 'Allergy consultation weight',
          recordedBy: 'vet',
        ),
      ],
      overallStatus: HealthStatus.good,
      activeAlerts: [
        HealthAlert(
          id: 'alert_3',
          petId: '3',
          type: AlertType.medication,
          severity: AlertSeverity.high,
          title: 'Medication Refill Needed',
          description: 'Apoquel prescription expires in 3 days. Contact vet for refill.',
          createdAt: DateTime.now().subtract(const Duration(hours: 12)),
          recommendedActions: [
            'Contact Dr. Michael Brown for prescription refill',
            'Schedule follow-up appointment if needed',
            'Monitor allergy symptoms',
          ],
          data: {
            'medicationName': 'Apoquel 5.4mg',
            'expiryDate': DateTime.now().add(const Duration(days: 3)).toIso8601String(),
            'vetId': '3',
          },
        ),
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
  ];

  static final List<PetPhoto> _petPhotos = [
    PetPhoto(
      id: 'photo_1',
      petId: '1',
      url: 'https://images.unsplash.com/photo-1552053831-71594a27632d?w=400',
      thumbnailUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?w=150',
      caption: 'Buddy enjoying the park',
      tags: ['outdoor', 'happy', 'exercise'],
      type: PhotoType.general,
      takenAt: DateTime.now().subtract(const Duration(days: 5)),
      uploadedAt: DateTime.now().subtract(const Duration(days: 5)),
      isPrimary: true,
    ),
    PetPhoto(
      id: 'photo_2',
      petId: '1',
      url: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=400',
      thumbnailUrl: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=150',
      caption: 'Post-grooming photo',
      tags: ['grooming', 'clean', 'handsome'],
      type: PhotoType.general,
      takenAt: DateTime.now().subtract(const Duration(days: 12)),
      uploadedAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
    PetPhoto(
      id: 'photo_3',
      petId: '2',
      url: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400',
      thumbnailUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=150',
      caption: 'Luna after dental cleaning',
      tags: ['dental', 'health', 'vet'],
      type: PhotoType.medical,
      takenAt: DateTime.now().subtract(const Duration(days: 2)),
      uploadedAt: DateTime.now().subtract(const Duration(days: 2)),
      isPrimary: true,
    ),
    PetPhoto(
      id: 'photo_4',
      petId: '3',
      url: 'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=400',
      thumbnailUrl: 'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=150',
      caption: 'Max showing improved skin condition',
      tags: ['health', 'improvement', 'treatment'],
      type: PhotoType.after,
      takenAt: DateTime.now().subtract(const Duration(days: 1)),
      uploadedAt: DateTime.now().subtract(const Duration(days: 1)),
      isPrimary: true,
    ),
  ];

  static final List<CareReminder> _careReminders = [
    CareReminder(
      id: 'reminder_1',
      petId: '1',
      type: ReminderType.vaccination,
      title: 'DHPP Vaccination',
      description: 'Annual DHPP vaccination is due. Schedule appointment with vet.',
      dueDate: DateTime.now().add(const Duration(days: 5)),
      frequency: ReminderFrequency.yearly,
      priority: ReminderPriority.high,
      tags: ['vaccination', 'annual', 'required'],
      data: {
        'vaccinationType': 'DHPP',
        'lastVaccination': DateTime.now().subtract(const Duration(days: 360)).toIso8601String(),
      },
    ),
    CareReminder(
      id: 'reminder_2',
      petId: '1',
      type: ReminderType.medication,
      title: 'Heartgard Plus',
      description: 'Monthly heartworm prevention medication',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      frequency: ReminderFrequency.monthly,
      priority: ReminderPriority.medium,
      tags: ['medication', 'heartworm', 'monthly'],
      data: {
        'medicationName': 'Heartgard Plus',
        'dosage': '1 tablet',
      },
    ),
    CareReminder(
      id: 'reminder_3',
      petId: '1',
      type: ReminderType.grooming,
      title: 'Professional Grooming',
      description: 'Quarterly grooming appointment for nail trim and bath',
      dueDate: DateTime.now().add(const Duration(days: 14)),
      frequency: ReminderFrequency.quarterly,
      priority: ReminderPriority.low,
      tags: ['grooming', 'nails', 'bath'],
    ),
    CareReminder(
      id: 'reminder_4',
      petId: '2',
      type: ReminderType.dental,
      title: 'Dental Check Follow-up',
      description: 'Follow-up appointment after dental cleaning',
      dueDate: DateTime.now().add(const Duration(days: 30)),
      frequency: ReminderFrequency.once,
      priority: ReminderPriority.medium,
      tags: ['dental', 'follow-up', 'checkup'],
    ),
    CareReminder(
      id: 'reminder_5',
      petId: '3',
      type: ReminderType.medication,
      title: 'Apoquel Refill',
      description: 'Prescription refill for allergy medication',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      frequency: ReminderFrequency.monthly,
      priority: ReminderPriority.critical,
      tags: ['medication', 'allergy', 'prescription'],
      data: {
        'medicationName': 'Apoquel 5.4mg',
        'vetId': '3',
      },
    ),
    CareReminder(
      id: 'reminder_6',
      petId: '3',
      type: ReminderType.checkup,
      title: 'Allergy Follow-up',
      description: 'Follow-up appointment to assess allergy treatment progress',
      dueDate: DateTime.now().add(const Duration(days: 60)),
      frequency: ReminderFrequency.quarterly,
      priority: ReminderPriority.medium,
      tags: ['checkup', 'allergy', 'follow-up'],
    ),
  ];

  static final List<PetActivityLog> _activityLogs = [
    PetActivityLog(
      id: 'activity_1',
      petId: '1',
      type: ActivityType.exercise,
      title: 'Morning Walk',
      description: 'Regular morning walk around the neighborhood',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      duration: const Duration(minutes: 45),
      tags: ['walk', 'exercise', 'outdoor'],
      recordedBy: 'owner',
      data: {
        'distance': '2.5 km',
        'weather': 'sunny',
      },
    ),
    PetActivityLog(
      id: 'activity_2',
      petId: '1',
      type: ActivityType.feeding,
      title: 'Breakfast',
      description: 'Morning meal with reduced portion',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      tags: ['feeding', 'breakfast', 'diet'],
      recordedBy: 'owner',
      data: {
        'foodType': 'Dry kibble',
        'amount': '1.5 cups',
        'notes': 'Reduced portion for weight management',
      },
    ),
    PetActivityLog(
      id: 'activity_3',
      petId: '2',
      type: ActivityType.grooming,
      title: 'Brushing Session',
      description: 'Daily brushing to prevent matting',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      duration: const Duration(minutes: 15),
      tags: ['grooming', 'brushing', 'maintenance'],
      recordedBy: 'owner',
    ),
    PetActivityLog(
      id: 'activity_4',
      petId: '3',
      type: ActivityType.medication,
      title: 'Apoquel Administration',
      description: 'Daily allergy medication given with food',
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      tags: ['medication', 'allergy', 'treatment'],
      recordedBy: 'owner',
      data: {
        'medicationName': 'Apoquel 5.4mg',
        'dosage': '1 tablet',
        'givenWith': 'breakfast',
      },
    ),
  ];

  static Future<PetHealthProfile?> getHealthProfile(String petId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    try {
      final profile = _healthProfiles.firstWhere((profile) => profile.petId == petId);
      print('DEBUG: MockPetHealthService.getHealthProfile');
      print('DEBUG: Pet ID: $petId');
      print('DEBUG: Profile found: ${profile.id}');
      return profile;
    } catch (e) {
      print('DEBUG: No health profile found for pet: $petId');
      return null;
    }
  }

  static Future<List<PetPhoto>> getPetPhotos(String petId, {PhotoType? type}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    var photos = _petPhotos.where((photo) => photo.petId == petId).toList();
    
    if (type != null) {
      photos = photos.where((photo) => photo.type == type).toList();
    }
    
    photos.sort((a, b) => b.takenAt.compareTo(a.takenAt));
    
    print('DEBUG: MockPetHealthService.getPetPhotos');
    print('DEBUG: Pet ID: $petId, Type: $type');
    print('DEBUG: Found ${photos.length} photos');
    
    return photos;
  }

  static Future<List<CareReminder>> getCareReminders(String petId, {bool overdueOnly = false}) async {
    await Future.delayed(const Duration(milliseconds: 350));
    
    var reminders = _careReminders.where((reminder) => 
        reminder.petId == petId && !reminder.isCompleted).toList();
    
    if (overdueOnly) {
      reminders = reminders.where((reminder) => reminder.isOverdue).toList();
    }
    
    reminders.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    
    print('DEBUG: MockPetHealthService.getCareReminders');
    print('DEBUG: Pet ID: $petId, Overdue only: $overdueOnly');
    print('DEBUG: Found ${reminders.length} reminders');
    
    return reminders;
  }

  static Future<List<PetActivityLog>> getActivityLogs(String petId, {
    ActivityType? type,
    DateTime? startDate,
    DateTime? endDate,
    int limit = 50,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    var logs = _activityLogs.where((log) => log.petId == petId).toList();
    
    if (type != null) {
      logs = logs.where((log) => log.type == type).toList();
    }
    
    if (startDate != null) {
      logs = logs.where((log) => log.timestamp.isAfter(startDate)).toList();
    }
    
    if (endDate != null) {
      logs = logs.where((log) => log.timestamp.isBefore(endDate)).toList();
    }
    
    logs.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    
    if (logs.length > limit) {
      logs = logs.take(limit).toList();
    }
    
    print('DEBUG: MockPetHealthService.getActivityLogs');
    print('DEBUG: Pet ID: $petId, Type: $type');
    print('DEBUG: Found ${logs.length} activity logs');
    
    return logs;
  }

  static Future<WeightRecord> addWeightRecord(CreateWeightRecordRequest request) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final newRecord = WeightRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      petId: request.petId,
      weight: request.weight,
      unit: request.unit,
      date: request.date,
      notes: request.notes,
      recordedBy: 'owner',
    );
    
    // Update health profile weight history
    final profileIndex = _healthProfiles.indexWhere((profile) => profile.petId == request.petId);
    if (profileIndex != -1) {
      final profile = _healthProfiles[profileIndex];
      final updatedWeightHistory = [newRecord, ...profile.weightHistory];
      
      _healthProfiles[profileIndex] = profile.copyWith(
        currentWeight: request.weight,
        weightHistory: updatedWeightHistory,
        updatedAt: DateTime.now(),
      );
    }
    
    print('DEBUG: MockPetHealthService.addWeightRecord');
    print('DEBUG: Pet ID: ${request.petId}, Weight: ${request.weight} ${request.unit}');
    
    return newRecord;
  }

  static Future<CareReminder> createCareReminder(CreateCareReminderRequest request) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final newReminder = CareReminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      petId: request.petId,
      type: request.type,
      title: request.title,
      description: request.description,
      dueDate: request.dueDate,
      frequency: request.frequency,
      priority: request.priority,
      tags: request.tags,
      data: request.data,
    );
    
    _careReminders.add(newReminder);
    
    print('DEBUG: MockPetHealthService.createCareReminder');
    print('DEBUG: Pet ID: ${request.petId}, Type: ${request.type}');
    print('DEBUG: Due date: ${request.dueDate}');
    
    return newReminder;
  }

  static Future<PetActivityLog> logActivity(CreateActivityLogRequest request) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final newLog = PetActivityLog(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      petId: request.petId,
      type: request.type,
      title: request.title,
      description: request.description,
      timestamp: request.timestamp,
      duration: request.duration,
      data: request.data,
      tags: request.tags,
      recordedBy: 'owner',
    );
    
    _activityLogs.insert(0, newLog);
    
    print('DEBUG: MockPetHealthService.logActivity');
    print('DEBUG: Pet ID: ${request.petId}, Type: ${request.type}');
    print('DEBUG: Activity: ${request.title}');
    
    return newLog;
  }

  static Future<void> completeCareReminder(String reminderId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final index = _careReminders.indexWhere((reminder) => reminder.id == reminderId);
    if (index != -1) {
      _careReminders[index] = _careReminders[index].copyWith(
        isCompleted: true,
        completedAt: DateTime.now(),
      );
      
      print('DEBUG: MockPetHealthService.completeCareReminder');
      print('DEBUG: Reminder ID: $reminderId completed');
    }
  }

  static Future<void> resolveHealthAlert(String alertId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    for (int i = 0; i < _healthProfiles.length; i++) {
      final profile = _healthProfiles[i];
      final alertIndex = profile.activeAlerts.indexWhere((alert) => alert.id == alertId);
      
      if (alertIndex != -1) {
        final updatedAlerts = List<HealthAlert>.from(profile.activeAlerts);
        updatedAlerts[alertIndex] = updatedAlerts[alertIndex].copyWith(
          isResolved: true,
          resolvedAt: DateTime.now(),
        );
        
        _healthProfiles[i] = profile.copyWith(
          activeAlerts: updatedAlerts,
          updatedAt: DateTime.now(),
        );
        
        print('DEBUG: MockPetHealthService.resolveHealthAlert');
        print('DEBUG: Alert ID: $alertId resolved');
        break;
      }
    }
  }

  static Future<PetPhoto> uploadPhoto({
    required String petId,
    required String url,
    String? caption,
    List<String> tags = const [],
    PhotoType type = PhotoType.general,
    bool isPrimary = false,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newPhoto = PetPhoto(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      petId: petId,
      url: url,
      thumbnailUrl: url.replaceAll('w=400', 'w=150'),
      caption: caption,
      tags: tags,
      type: type,
      takenAt: DateTime.now(),
      uploadedAt: DateTime.now(),
      isPrimary: isPrimary,
    );
    
    // If this is set as primary, unset other primary photos
    if (isPrimary) {
      for (int i = 0; i < _petPhotos.length; i++) {
        if (_petPhotos[i].petId == petId && _petPhotos[i].isPrimary) {
          _petPhotos[i] = _petPhotos[i].copyWith(isPrimary: false);
        }
      }
    }
    
    _petPhotos.insert(0, newPhoto);
    
    print('DEBUG: MockPetHealthService.uploadPhoto');
    print('DEBUG: Pet ID: $petId, Type: $type');
    print('DEBUG: Photo uploaded: ${newPhoto.id}');
    
    return newPhoto;
  }

  static Future<Map<String, dynamic>> getHealthSummary(String petId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final profile = await getHealthProfile(petId);
    if (profile == null) {
      return {};
    }
    
    final reminders = await getCareReminders(petId);
    final overdueReminders = reminders.where((r) => r.isOverdue).length;
    final dueSoonReminders = reminders.where((r) => r.isDueSoon && !r.isOverdue).length;
    
    final recentLogs = await getActivityLogs(petId, 
        startDate: DateTime.now().subtract(const Duration(days: 7)), limit: 10);
    
    final summary = {
      'overallStatus': profile.healthStatusDisplay,
      'activeAlerts': profile.activeAlerts.length,
      'overdueReminders': overdueReminders,
      'dueSoonReminders': dueSoonReminders,
      'recentActivities': recentLogs.length,
      'lastVetVisit': profile.lastVetVisit?.toIso8601String(),
      'nextVetVisit': profile.nextVetVisit?.toIso8601String(),
      'currentWeight': profile.currentWeight,
      'idealWeight': profile.idealWeight,
      'weightTrend': profile.weightTrend,
      'chronicConditions': profile.chronicConditions.length,
      'currentMedications': profile.currentMedications.length,
    };
    
    print('DEBUG: MockPetHealthService.getHealthSummary');
    print('DEBUG: Pet ID: $petId');
    print('DEBUG: Summary generated with ${summary.length} metrics');
    
    return summary;
  }
}
