import 'package:json_annotation/json_annotation.dart';
import 'medical_record.dart';

part 'pet_health.g.dart';

@JsonSerializable()
class PetHealthProfile {
  final String id;
  final String petId;
  final double? currentWeight;
  final double? idealWeight;
  final String? bodyConditionScore; // 1-9 scale
  final List<String> allergies;
  final List<String> chronicConditions;
  final List<String> currentMedications;
  final DateTime? lastVetVisit;
  final DateTime? nextVetVisit;
  final List<VitalSigns> vitalHistory;
  final List<WeightRecord> weightHistory;
  final HealthStatus overallStatus;
  final List<HealthAlert> activeAlerts;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PetHealthProfile({
    required this.id,
    required this.petId,
    this.currentWeight,
    this.idealWeight,
    this.bodyConditionScore,
    required this.allergies,
    required this.chronicConditions,
    required this.currentMedications,
    this.lastVetVisit,
    this.nextVetVisit,
    required this.vitalHistory,
    required this.weightHistory,
    required this.overallStatus,
    required this.activeAlerts,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PetHealthProfile.fromJson(Map<String, dynamic> json) => 
      _$PetHealthProfileFromJson(json);
  Map<String, dynamic> toJson() => _$PetHealthProfileToJson(this);

  PetHealthProfile copyWith({
    String? id,
    String? petId,
    double? currentWeight,
    double? idealWeight,
    String? bodyConditionScore,
    List<String>? allergies,
    List<String>? chronicConditions,
    List<String>? currentMedications,
    DateTime? lastVetVisit,
    DateTime? nextVetVisit,
    List<VitalSigns>? vitalHistory,
    List<WeightRecord>? weightHistory,
    HealthStatus? overallStatus,
    List<HealthAlert>? activeAlerts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PetHealthProfile(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      currentWeight: currentWeight ?? this.currentWeight,
      idealWeight: idealWeight ?? this.idealWeight,
      bodyConditionScore: bodyConditionScore ?? this.bodyConditionScore,
      allergies: allergies ?? this.allergies,
      chronicConditions: chronicConditions ?? this.chronicConditions,
      currentMedications: currentMedications ?? this.currentMedications,
      lastVetVisit: lastVetVisit ?? this.lastVetVisit,
      nextVetVisit: nextVetVisit ?? this.nextVetVisit,
      vitalHistory: vitalHistory ?? this.vitalHistory,
      weightHistory: weightHistory ?? this.weightHistory,
      overallStatus: overallStatus ?? this.overallStatus,
      activeAlerts: activeAlerts ?? this.activeAlerts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isOverweight => currentWeight != null && 
                          idealWeight != null && 
                          currentWeight! > idealWeight! * 1.15;

  bool get isUnderweight => currentWeight != null && 
                           idealWeight != null && 
                           currentWeight! < idealWeight! * 0.85;

  bool get hasActiveAlerts => activeAlerts.isNotEmpty;

  double? get weightTrend {
    if (weightHistory.length < 2) return null;
    final recent = weightHistory.take(2).toList()..sort((a, b) => b.date.compareTo(a.date));
    return recent[0].weight - recent[1].weight;
  }

  String get healthStatusDisplay {
    switch (overallStatus) {
      case HealthStatus.excellent:
        return 'Excellent';
      case HealthStatus.good:
        return 'Good';
      case HealthStatus.fair:
        return 'Fair';
      case HealthStatus.poor:
        return 'Poor';
      case HealthStatus.critical:
        return 'Critical';
    }
  }
}

@JsonEnum()
enum HealthStatus {
  @JsonValue('excellent')
  excellent,
  @JsonValue('good')
  good,
  @JsonValue('fair')
  fair,
  @JsonValue('poor')
  poor,
  @JsonValue('critical')
  critical,
}

@JsonSerializable()
class WeightRecord {
  final String id;
  final String petId;
  final double weight;
  final String unit; // kg, lbs
  final DateTime date;
  final String? notes;
  final String? recordedBy; // owner, vet, etc.

  const WeightRecord({
    required this.id,
    required this.petId,
    required this.weight,
    required this.unit,
    required this.date,
    this.notes,
    this.recordedBy,
  });

  factory WeightRecord.fromJson(Map<String, dynamic> json) => 
      _$WeightRecordFromJson(json);
  Map<String, dynamic> toJson() => _$WeightRecordToJson(this);

  String get displayWeight => '${weight.toStringAsFixed(1)} $unit';
}

@JsonSerializable()
class HealthAlert {
  final String id;
  final String petId;
  final AlertType type;
  final AlertSeverity severity;
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  final bool isResolved;
  final Map<String, dynamic>? data;
  final List<String> recommendedActions;

  const HealthAlert({
    required this.id,
    required this.petId,
    required this.type,
    required this.severity,
    required this.title,
    required this.description,
    required this.createdAt,
    this.resolvedAt,
    this.isResolved = false,
    this.data,
    required this.recommendedActions,
  });

  factory HealthAlert.fromJson(Map<String, dynamic> json) => 
      _$HealthAlertFromJson(json);
  Map<String, dynamic> toJson() => _$HealthAlertToJson(this);

  HealthAlert copyWith({
    String? id,
    String? petId,
    AlertType? type,
    AlertSeverity? severity,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? resolvedAt,
    bool? isResolved,
    Map<String, dynamic>? data,
    List<String>? recommendedActions,
  }) {
    return HealthAlert(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      type: type ?? this.type,
      severity: severity ?? this.severity,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      isResolved: isResolved ?? this.isResolved,
      data: data ?? this.data,
      recommendedActions: recommendedActions ?? this.recommendedActions,
    );
  }

  String get severityDisplay {
    switch (severity) {
      case AlertSeverity.low:
        return 'Low';
      case AlertSeverity.medium:
        return 'Medium';
      case AlertSeverity.high:
        return 'High';
      case AlertSeverity.critical:
        return 'Critical';
    }
  }

  String get typeDisplay {
    switch (type) {
      case AlertType.vaccination:
        return 'Vaccination';
      case AlertType.medication:
        return 'Medication';
      case AlertType.weight:
        return 'Weight';
      case AlertType.appointment:
        return 'Appointment';
      case AlertType.health:
        return 'Health';
      case AlertType.behavior:
        return 'Behavior';
    }
  }
}

@JsonEnum()
enum AlertType {
  @JsonValue('vaccination')
  vaccination,
  @JsonValue('medication')
  medication,
  @JsonValue('weight')
  weight,
  @JsonValue('appointment')
  appointment,
  @JsonValue('health')
  health,
  @JsonValue('behavior')
  behavior,
}

@JsonEnum()
enum AlertSeverity {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('critical')
  critical,
}

@JsonSerializable()
class PetPhoto {
  final String id;
  final String petId;
  final String url;
  final String? thumbnailUrl;
  final String? caption;
  final List<String> tags;
  final PhotoType type;
  final DateTime takenAt;
  final DateTime uploadedAt;
  final bool isPrimary;
  final Map<String, dynamic>? metadata;

  const PetPhoto({
    required this.id,
    required this.petId,
    required this.url,
    this.thumbnailUrl,
    this.caption,
    required this.tags,
    required this.type,
    required this.takenAt,
    required this.uploadedAt,
    this.isPrimary = false,
    this.metadata,
  });

  factory PetPhoto.fromJson(Map<String, dynamic> json) => 
      _$PetPhotoFromJson(json);
  Map<String, dynamic> toJson() => _$PetPhotoToJson(this);

  PetPhoto copyWith({
    String? id,
    String? petId,
    String? url,
    String? thumbnailUrl,
    String? caption,
    List<String>? tags,
    PhotoType? type,
    DateTime? takenAt,
    DateTime? uploadedAt,
    bool? isPrimary,
    Map<String, dynamic>? metadata,
  }) {
    return PetPhoto(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      url: url ?? this.url,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      caption: caption ?? this.caption,
      tags: tags ?? this.tags,
      type: type ?? this.type,
      takenAt: takenAt ?? this.takenAt,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      isPrimary: isPrimary ?? this.isPrimary,
      metadata: metadata ?? this.metadata,
    );
  }

  String get typeDisplay {
    switch (type) {
      case PhotoType.profile:
        return 'Profile';
      case PhotoType.medical:
        return 'Medical';
      case PhotoType.general:
        return 'General';
      case PhotoType.before:
        return 'Before';
      case PhotoType.after:
        return 'After';
    }
  }
}

@JsonEnum()
enum PhotoType {
  @JsonValue('profile')
  profile,
  @JsonValue('medical')
  medical,
  @JsonValue('general')
  general,
  @JsonValue('before')
  before,
  @JsonValue('after')
  after,
}

@JsonSerializable()
class CareReminder {
  final String id;
  final String petId;
  final ReminderType type;
  final String title;
  final String description;
  final DateTime dueDate;
  final ReminderFrequency frequency;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime? nextDueDate;
  final ReminderPriority priority;
  final List<String> tags;
  final Map<String, dynamic>? data;

  const CareReminder({
    required this.id,
    required this.petId,
    required this.type,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.frequency,
    this.isCompleted = false,
    this.completedAt,
    this.nextDueDate,
    required this.priority,
    required this.tags,
    this.data,
  });

  factory CareReminder.fromJson(Map<String, dynamic> json) => 
      _$CareReminderFromJson(json);
  Map<String, dynamic> toJson() => _$CareReminderToJson(this);

  CareReminder copyWith({
    String? id,
    String? petId,
    ReminderType? type,
    String? title,
    String? description,
    DateTime? dueDate,
    ReminderFrequency? frequency,
    bool? isCompleted,
    DateTime? completedAt,
    DateTime? nextDueDate,
    ReminderPriority? priority,
    List<String>? tags,
    Map<String, dynamic>? data,
  }) {
    return CareReminder(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      frequency: frequency ?? this.frequency,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      priority: priority ?? this.priority,
      tags: tags ?? this.tags,
      data: data ?? this.data,
    );
  }

  bool get isOverdue => !isCompleted && DateTime.now().isAfter(dueDate);
  bool get isDueSoon => !isCompleted && 
                       DateTime.now().difference(dueDate).inDays.abs() <= 7;

  String get typeDisplay {
    switch (type) {
      case ReminderType.vaccination:
        return 'Vaccination';
      case ReminderType.medication:
        return 'Medication';
      case ReminderType.grooming:
        return 'Grooming';
      case ReminderType.exercise:
        return 'Exercise';
      case ReminderType.feeding:
        return 'Feeding';
      case ReminderType.checkup:
        return 'Checkup';
      case ReminderType.dental:
        return 'Dental Care';
      case ReminderType.parasite:
        return 'Parasite Prevention';
    }
  }

  String get priorityDisplay {
    switch (priority) {
      case ReminderPriority.low:
        return 'Low';
      case ReminderPriority.medium:
        return 'Medium';
      case ReminderPriority.high:
        return 'High';
      case ReminderPriority.critical:
        return 'Critical';
    }
  }

  String get frequencyDisplay {
    switch (frequency) {
      case ReminderFrequency.once:
        return 'One-time';
      case ReminderFrequency.daily:
        return 'Daily';
      case ReminderFrequency.weekly:
        return 'Weekly';
      case ReminderFrequency.monthly:
        return 'Monthly';
      case ReminderFrequency.quarterly:
        return 'Quarterly';
      case ReminderFrequency.yearly:
        return 'Yearly';
    }
  }
}

@JsonEnum()
enum ReminderType {
  @JsonValue('vaccination')
  vaccination,
  @JsonValue('medication')
  medication,
  @JsonValue('grooming')
  grooming,
  @JsonValue('exercise')
  exercise,
  @JsonValue('feeding')
  feeding,
  @JsonValue('checkup')
  checkup,
  @JsonValue('dental')
  dental,
  @JsonValue('parasite')
  parasite,
}

@JsonEnum()
enum ReminderFrequency {
  @JsonValue('once')
  once,
  @JsonValue('daily')
  daily,
  @JsonValue('weekly')
  weekly,
  @JsonValue('monthly')
  monthly,
  @JsonValue('quarterly')
  quarterly,
  @JsonValue('yearly')
  yearly,
}

@JsonEnum()
enum ReminderPriority {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('critical')
  critical,
}

@JsonSerializable()
class PetActivityLog {
  final String id;
  final String petId;
  final ActivityType type;
  final String title;
  final String? description;
  final DateTime timestamp;
  final Duration? duration;
  final Map<String, dynamic>? data;
  final List<String> tags;
  final String? recordedBy;

  const PetActivityLog({
    required this.id,
    required this.petId,
    required this.type,
    required this.title,
    this.description,
    required this.timestamp,
    this.duration,
    this.data,
    required this.tags,
    this.recordedBy,
  });

  factory PetActivityLog.fromJson(Map<String, dynamic> json) => 
      _$PetActivityLogFromJson(json);
  Map<String, dynamic> toJson() => _$PetActivityLogToJson(this);

  String get typeDisplay {
    switch (type) {
      case ActivityType.feeding:
        return 'Feeding';
      case ActivityType.exercise:
        return 'Exercise';
      case ActivityType.medication:
        return 'Medication';
      case ActivityType.grooming:
        return 'Grooming';
      case ActivityType.play:
        return 'Play';
      case ActivityType.sleep:
        return 'Sleep';
      case ActivityType.bathroom:
        return 'Bathroom';
      case ActivityType.training:
        return 'Training';
      case ActivityType.vet_visit:
        return 'Vet Visit';
      case ActivityType.other:
        return 'Other';
    }
  }

  String get durationDisplay {
    if (duration == null) return 'N/A';
    final hours = duration!.inHours;
    final minutes = duration!.inMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }
}

@JsonEnum()
enum ActivityType {
  @JsonValue('feeding')
  feeding,
  @JsonValue('exercise')
  exercise,
  @JsonValue('medication')
  medication,
  @JsonValue('grooming')
  grooming,
  @JsonValue('play')
  play,
  @JsonValue('sleep')
  sleep,
  @JsonValue('bathroom')
  bathroom,
  @JsonValue('training')
  training,
  @JsonValue('vet_visit')
  vet_visit,
  @JsonValue('other')
  other,
}

@JsonSerializable()
class CreateWeightRecordRequest {
  final String petId;
  final double weight;
  final String unit;
  final DateTime date;
  final String? notes;

  const CreateWeightRecordRequest({
    required this.petId,
    required this.weight,
    required this.unit,
    required this.date,
    this.notes,
  });

  factory CreateWeightRecordRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateWeightRecordRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateWeightRecordRequestToJson(this);
}

@JsonSerializable()
class CreateCareReminderRequest {
  final String petId;
  final ReminderType type;
  final String title;
  final String description;
  final DateTime dueDate;
  final ReminderFrequency frequency;
  final ReminderPriority priority;
  final List<String> tags;
  final Map<String, dynamic>? data;

  const CreateCareReminderRequest({
    required this.petId,
    required this.type,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.frequency,
    required this.priority,
    required this.tags,
    this.data,
  });

  factory CreateCareReminderRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateCareReminderRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateCareReminderRequestToJson(this);
}

@JsonSerializable()
class CreateActivityLogRequest {
  final String petId;
  final ActivityType type;
  final String title;
  final String? description;
  final DateTime timestamp;
  final Duration? duration;
  final Map<String, dynamic>? data;
  final List<String> tags;

  const CreateActivityLogRequest({
    required this.petId,
    required this.type,
    required this.title,
    this.description,
    required this.timestamp,
    this.duration,
    this.data,
    required this.tags,
  });

  factory CreateActivityLogRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateActivityLogRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateActivityLogRequestToJson(this);
}
