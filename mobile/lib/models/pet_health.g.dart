// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_health.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PetHealthProfile _$PetHealthProfileFromJson(Map<String, dynamic> json) =>
    PetHealthProfile(
      id: json['id'] as String,
      petId: json['petId'] as String,
      currentWeight: (json['currentWeight'] as num?)?.toDouble(),
      idealWeight: (json['idealWeight'] as num?)?.toDouble(),
      bodyConditionScore: json['bodyConditionScore'] as String?,
      allergies:
          (json['allergies'] as List<dynamic>).map((e) => e as String).toList(),
      chronicConditions: (json['chronicConditions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      currentMedications: (json['currentMedications'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      lastVetVisit: json['lastVetVisit'] == null
          ? null
          : DateTime.parse(json['lastVetVisit'] as String),
      nextVetVisit: json['nextVetVisit'] == null
          ? null
          : DateTime.parse(json['nextVetVisit'] as String),
      vitalHistory: (json['vitalHistory'] as List<dynamic>)
          .map((e) => VitalSigns.fromJson(e as Map<String, dynamic>))
          .toList(),
      weightHistory: (json['weightHistory'] as List<dynamic>)
          .map((e) => WeightRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      overallStatus: $enumDecode(_$HealthStatusEnumMap, json['overallStatus']),
      activeAlerts: (json['activeAlerts'] as List<dynamic>)
          .map((e) => HealthAlert.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PetHealthProfileToJson(PetHealthProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'currentWeight': instance.currentWeight,
      'idealWeight': instance.idealWeight,
      'bodyConditionScore': instance.bodyConditionScore,
      'allergies': instance.allergies,
      'chronicConditions': instance.chronicConditions,
      'currentMedications': instance.currentMedications,
      'lastVetVisit': instance.lastVetVisit?.toIso8601String(),
      'nextVetVisit': instance.nextVetVisit?.toIso8601String(),
      'vitalHistory': instance.vitalHistory,
      'weightHistory': instance.weightHistory,
      'overallStatus': _$HealthStatusEnumMap[instance.overallStatus]!,
      'activeAlerts': instance.activeAlerts,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$HealthStatusEnumMap = {
  HealthStatus.excellent: 'excellent',
  HealthStatus.good: 'good',
  HealthStatus.fair: 'fair',
  HealthStatus.poor: 'poor',
  HealthStatus.critical: 'critical',
};

WeightRecord _$WeightRecordFromJson(Map<String, dynamic> json) => WeightRecord(
      id: json['id'] as String,
      petId: json['petId'] as String,
      weight: (json['weight'] as num).toDouble(),
      unit: json['unit'] as String,
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
      recordedBy: json['recordedBy'] as String?,
    );

Map<String, dynamic> _$WeightRecordToJson(WeightRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'weight': instance.weight,
      'unit': instance.unit,
      'date': instance.date.toIso8601String(),
      'notes': instance.notes,
      'recordedBy': instance.recordedBy,
    };

HealthAlert _$HealthAlertFromJson(Map<String, dynamic> json) => HealthAlert(
      id: json['id'] as String,
      petId: json['petId'] as String,
      type: $enumDecode(_$AlertTypeEnumMap, json['type']),
      severity: $enumDecode(_$AlertSeverityEnumMap, json['severity']),
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      resolvedAt: json['resolvedAt'] == null
          ? null
          : DateTime.parse(json['resolvedAt'] as String),
      isResolved: json['isResolved'] as bool? ?? false,
      data: json['data'] as Map<String, dynamic>?,
      recommendedActions: (json['recommendedActions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$HealthAlertToJson(HealthAlert instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'type': _$AlertTypeEnumMap[instance.type]!,
      'severity': _$AlertSeverityEnumMap[instance.severity]!,
      'title': instance.title,
      'description': instance.description,
      'createdAt': instance.createdAt.toIso8601String(),
      'resolvedAt': instance.resolvedAt?.toIso8601String(),
      'isResolved': instance.isResolved,
      'data': instance.data,
      'recommendedActions': instance.recommendedActions,
    };

const _$AlertTypeEnumMap = {
  AlertType.vaccination: 'vaccination',
  AlertType.medication: 'medication',
  AlertType.weight: 'weight',
  AlertType.appointment: 'appointment',
  AlertType.health: 'health',
  AlertType.behavior: 'behavior',
};

const _$AlertSeverityEnumMap = {
  AlertSeverity.low: 'low',
  AlertSeverity.medium: 'medium',
  AlertSeverity.high: 'high',
  AlertSeverity.critical: 'critical',
};

PetPhoto _$PetPhotoFromJson(Map<String, dynamic> json) => PetPhoto(
      id: json['id'] as String,
      petId: json['petId'] as String,
      url: json['url'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      caption: json['caption'] as String?,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      type: $enumDecode(_$PhotoTypeEnumMap, json['type']),
      takenAt: DateTime.parse(json['takenAt'] as String),
      uploadedAt: DateTime.parse(json['uploadedAt'] as String),
      isPrimary: json['isPrimary'] as bool? ?? false,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PetPhotoToJson(PetPhoto instance) => <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'url': instance.url,
      'thumbnailUrl': instance.thumbnailUrl,
      'caption': instance.caption,
      'tags': instance.tags,
      'type': _$PhotoTypeEnumMap[instance.type]!,
      'takenAt': instance.takenAt.toIso8601String(),
      'uploadedAt': instance.uploadedAt.toIso8601String(),
      'isPrimary': instance.isPrimary,
      'metadata': instance.metadata,
    };

const _$PhotoTypeEnumMap = {
  PhotoType.profile: 'profile',
  PhotoType.medical: 'medical',
  PhotoType.general: 'general',
  PhotoType.before: 'before',
  PhotoType.after: 'after',
};

CareReminder _$CareReminderFromJson(Map<String, dynamic> json) => CareReminder(
      id: json['id'] as String,
      petId: json['petId'] as String,
      type: $enumDecode(_$ReminderTypeEnumMap, json['type']),
      title: json['title'] as String,
      description: json['description'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      frequency: $enumDecode(_$ReminderFrequencyEnumMap, json['frequency']),
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      nextDueDate: json['nextDueDate'] == null
          ? null
          : DateTime.parse(json['nextDueDate'] as String),
      priority: $enumDecode(_$ReminderPriorityEnumMap, json['priority']),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CareReminderToJson(CareReminder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'type': _$ReminderTypeEnumMap[instance.type]!,
      'title': instance.title,
      'description': instance.description,
      'dueDate': instance.dueDate.toIso8601String(),
      'frequency': _$ReminderFrequencyEnumMap[instance.frequency]!,
      'isCompleted': instance.isCompleted,
      'completedAt': instance.completedAt?.toIso8601String(),
      'nextDueDate': instance.nextDueDate?.toIso8601String(),
      'priority': _$ReminderPriorityEnumMap[instance.priority]!,
      'tags': instance.tags,
      'data': instance.data,
    };

const _$ReminderTypeEnumMap = {
  ReminderType.vaccination: 'vaccination',
  ReminderType.medication: 'medication',
  ReminderType.grooming: 'grooming',
  ReminderType.exercise: 'exercise',
  ReminderType.feeding: 'feeding',
  ReminderType.checkup: 'checkup',
  ReminderType.dental: 'dental',
  ReminderType.parasite: 'parasite',
};

const _$ReminderFrequencyEnumMap = {
  ReminderFrequency.once: 'once',
  ReminderFrequency.daily: 'daily',
  ReminderFrequency.weekly: 'weekly',
  ReminderFrequency.monthly: 'monthly',
  ReminderFrequency.quarterly: 'quarterly',
  ReminderFrequency.yearly: 'yearly',
};

const _$ReminderPriorityEnumMap = {
  ReminderPriority.low: 'low',
  ReminderPriority.medium: 'medium',
  ReminderPriority.high: 'high',
  ReminderPriority.critical: 'critical',
};

PetActivityLog _$PetActivityLogFromJson(Map<String, dynamic> json) =>
    PetActivityLog(
      id: json['id'] as String,
      petId: json['petId'] as String,
      type: $enumDecode(_$ActivityTypeEnumMap, json['type']),
      title: json['title'] as String,
      description: json['description'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      duration: json['duration'] == null
          ? null
          : Duration(microseconds: (json['duration'] as num).toInt()),
      data: json['data'] as Map<String, dynamic>?,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      recordedBy: json['recordedBy'] as String?,
    );

Map<String, dynamic> _$PetActivityLogToJson(PetActivityLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'type': _$ActivityTypeEnumMap[instance.type]!,
      'title': instance.title,
      'description': instance.description,
      'timestamp': instance.timestamp.toIso8601String(),
      'duration': instance.duration?.inMicroseconds,
      'data': instance.data,
      'tags': instance.tags,
      'recordedBy': instance.recordedBy,
    };

const _$ActivityTypeEnumMap = {
  ActivityType.feeding: 'feeding',
  ActivityType.exercise: 'exercise',
  ActivityType.medication: 'medication',
  ActivityType.grooming: 'grooming',
  ActivityType.play: 'play',
  ActivityType.sleep: 'sleep',
  ActivityType.bathroom: 'bathroom',
  ActivityType.training: 'training',
  ActivityType.vet_visit: 'vet_visit',
  ActivityType.other: 'other',
};

CreateWeightRecordRequest _$CreateWeightRecordRequestFromJson(
        Map<String, dynamic> json) =>
    CreateWeightRecordRequest(
      petId: json['petId'] as String,
      weight: (json['weight'] as num).toDouble(),
      unit: json['unit'] as String,
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CreateWeightRecordRequestToJson(
        CreateWeightRecordRequest instance) =>
    <String, dynamic>{
      'petId': instance.petId,
      'weight': instance.weight,
      'unit': instance.unit,
      'date': instance.date.toIso8601String(),
      'notes': instance.notes,
    };

CreateCareReminderRequest _$CreateCareReminderRequestFromJson(
        Map<String, dynamic> json) =>
    CreateCareReminderRequest(
      petId: json['petId'] as String,
      type: $enumDecode(_$ReminderTypeEnumMap, json['type']),
      title: json['title'] as String,
      description: json['description'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      frequency: $enumDecode(_$ReminderFrequencyEnumMap, json['frequency']),
      priority: $enumDecode(_$ReminderPriorityEnumMap, json['priority']),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CreateCareReminderRequestToJson(
        CreateCareReminderRequest instance) =>
    <String, dynamic>{
      'petId': instance.petId,
      'type': _$ReminderTypeEnumMap[instance.type]!,
      'title': instance.title,
      'description': instance.description,
      'dueDate': instance.dueDate.toIso8601String(),
      'frequency': _$ReminderFrequencyEnumMap[instance.frequency]!,
      'priority': _$ReminderPriorityEnumMap[instance.priority]!,
      'tags': instance.tags,
      'data': instance.data,
    };

CreateActivityLogRequest _$CreateActivityLogRequestFromJson(
        Map<String, dynamic> json) =>
    CreateActivityLogRequest(
      petId: json['petId'] as String,
      type: $enumDecode(_$ActivityTypeEnumMap, json['type']),
      title: json['title'] as String,
      description: json['description'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      duration: json['duration'] == null
          ? null
          : Duration(microseconds: (json['duration'] as num).toInt()),
      data: json['data'] as Map<String, dynamic>?,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$CreateActivityLogRequestToJson(
        CreateActivityLogRequest instance) =>
    <String, dynamic>{
      'petId': instance.petId,
      'type': _$ActivityTypeEnumMap[instance.type]!,
      'title': instance.title,
      'description': instance.description,
      'timestamp': instance.timestamp.toIso8601String(),
      'duration': instance.duration?.inMicroseconds,
      'data': instance.data,
      'tags': instance.tags,
    };
