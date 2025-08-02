// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedicalRecord _$MedicalRecordFromJson(Map<String, dynamic> json) =>
    MedicalRecord(
      id: json['id'] as String,
      petId: json['petId'] as String,
      vetId: json['vetId'] as String,
      appointmentId: json['appointmentId'] as String?,
      visitDate: DateTime.parse(json['visitDate'] as String),
      diagnosis: json['diagnosis'] as String,
      treatment: json['treatment'] as String,
      notes: json['notes'] as String?,
      symptoms:
          (json['symptoms'] as List<dynamic>).map((e) => e as String).toList(),
      medications: (json['medications'] as List<dynamic>)
          .map((e) => Medication.fromJson(e as Map<String, dynamic>))
          .toList(),
      vaccinations: (json['vaccinations'] as List<dynamic>)
          .map((e) => Vaccination.fromJson(e as Map<String, dynamic>))
          .toList(),
      weight: (json['weight'] as num?)?.toDouble(),
      temperature: (json['temperature'] as num?)?.toDouble(),
      bloodPressure: json['bloodPressure'] as String?,
      heartRate: json['heartRate'] as String?,
      attachments: (json['attachments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$MedicalRecordToJson(MedicalRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'vetId': instance.vetId,
      'appointmentId': instance.appointmentId,
      'visitDate': instance.visitDate.toIso8601String(),
      'diagnosis': instance.diagnosis,
      'treatment': instance.treatment,
      'notes': instance.notes,
      'symptoms': instance.symptoms,
      'medications': instance.medications,
      'vaccinations': instance.vaccinations,
      'weight': instance.weight,
      'temperature': instance.temperature,
      'bloodPressure': instance.bloodPressure,
      'heartRate': instance.heartRate,
      'attachments': instance.attachments,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

Medication _$MedicationFromJson(Map<String, dynamic> json) => Medication(
      id: json['id'] as String,
      name: json['name'] as String,
      dosage: json['dosage'] as String,
      frequency: json['frequency'] as String,
      duration: json['duration'] as String,
      instructions: json['instructions'] as String?,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      status: $enumDecode(_$MedicationStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$MedicationToJson(Medication instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'dosage': instance.dosage,
      'frequency': instance.frequency,
      'duration': instance.duration,
      'instructions': instance.instructions,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'status': _$MedicationStatusEnumMap[instance.status]!,
    };

const _$MedicationStatusEnumMap = {
  MedicationStatus.active: 'active',
  MedicationStatus.completed: 'completed',
  MedicationStatus.discontinued: 'discontinued',
  MedicationStatus.paused: 'paused',
};

Vaccination _$VaccinationFromJson(Map<String, dynamic> json) => Vaccination(
      id: json['id'] as String,
      name: json['name'] as String,
      vaccine: json['vaccine'] as String,
      administeredDate: DateTime.parse(json['administeredDate'] as String),
      nextDueDate: json['nextDueDate'] == null
          ? null
          : DateTime.parse(json['nextDueDate'] as String),
      batchNumber: json['batchNumber'] as String?,
      manufacturer: json['manufacturer'] as String?,
      notes: json['notes'] as String?,
      status: $enumDecode(_$VaccinationStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$VaccinationToJson(Vaccination instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'vaccine': instance.vaccine,
      'administeredDate': instance.administeredDate.toIso8601String(),
      'nextDueDate': instance.nextDueDate?.toIso8601String(),
      'batchNumber': instance.batchNumber,
      'manufacturer': instance.manufacturer,
      'notes': instance.notes,
      'status': _$VaccinationStatusEnumMap[instance.status]!,
    };

const _$VaccinationStatusEnumMap = {
  VaccinationStatus.current: 'current',
  VaccinationStatus.overdue: 'overdue',
  VaccinationStatus.upcoming: 'upcoming',
  VaccinationStatus.expired: 'expired',
};

VitalSigns _$VitalSignsFromJson(Map<String, dynamic> json) => VitalSigns(
      weight: (json['weight'] as num?)?.toDouble(),
      temperature: (json['temperature'] as num?)?.toDouble(),
      bloodPressure: json['bloodPressure'] as String?,
      heartRate: json['heartRate'] as String?,
      respiratoryRate: json['respiratoryRate'] as String?,
      measuredAt: DateTime.parse(json['measuredAt'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$VitalSignsToJson(VitalSigns instance) =>
    <String, dynamic>{
      'weight': instance.weight,
      'temperature': instance.temperature,
      'bloodPressure': instance.bloodPressure,
      'heartRate': instance.heartRate,
      'respiratoryRate': instance.respiratoryRate,
      'measuredAt': instance.measuredAt.toIso8601String(),
      'notes': instance.notes,
    };

CreateMedicalRecordRequest _$CreateMedicalRecordRequestFromJson(
        Map<String, dynamic> json) =>
    CreateMedicalRecordRequest(
      petId: json['petId'] as String,
      vetId: json['vetId'] as String,
      appointmentId: json['appointmentId'] as String?,
      visitDate: DateTime.parse(json['visitDate'] as String),
      diagnosis: json['diagnosis'] as String,
      treatment: json['treatment'] as String,
      notes: json['notes'] as String?,
      symptoms:
          (json['symptoms'] as List<dynamic>).map((e) => e as String).toList(),
      medications: (json['medications'] as List<dynamic>)
          .map((e) =>
              CreateMedicationRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      vaccinations: (json['vaccinations'] as List<dynamic>)
          .map((e) =>
              CreateVaccinationRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      vitals: json['vitals'] == null
          ? null
          : VitalSigns.fromJson(json['vitals'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateMedicalRecordRequestToJson(
        CreateMedicalRecordRequest instance) =>
    <String, dynamic>{
      'petId': instance.petId,
      'vetId': instance.vetId,
      'appointmentId': instance.appointmentId,
      'visitDate': instance.visitDate.toIso8601String(),
      'diagnosis': instance.diagnosis,
      'treatment': instance.treatment,
      'notes': instance.notes,
      'symptoms': instance.symptoms,
      'medications': instance.medications,
      'vaccinations': instance.vaccinations,
      'vitals': instance.vitals,
    };

CreateMedicationRequest _$CreateMedicationRequestFromJson(
        Map<String, dynamic> json) =>
    CreateMedicationRequest(
      name: json['name'] as String,
      dosage: json['dosage'] as String,
      frequency: json['frequency'] as String,
      duration: json['duration'] as String,
      instructions: json['instructions'] as String?,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
    );

Map<String, dynamic> _$CreateMedicationRequestToJson(
        CreateMedicationRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'dosage': instance.dosage,
      'frequency': instance.frequency,
      'duration': instance.duration,
      'instructions': instance.instructions,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
    };

CreateVaccinationRequest _$CreateVaccinationRequestFromJson(
        Map<String, dynamic> json) =>
    CreateVaccinationRequest(
      name: json['name'] as String,
      vaccine: json['vaccine'] as String,
      administeredDate: DateTime.parse(json['administeredDate'] as String),
      nextDueDate: json['nextDueDate'] == null
          ? null
          : DateTime.parse(json['nextDueDate'] as String),
      batchNumber: json['batchNumber'] as String?,
      manufacturer: json['manufacturer'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CreateVaccinationRequestToJson(
        CreateVaccinationRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'vaccine': instance.vaccine,
      'administeredDate': instance.administeredDate.toIso8601String(),
      'nextDueDate': instance.nextDueDate?.toIso8601String(),
      'batchNumber': instance.batchNumber,
      'manufacturer': instance.manufacturer,
      'notes': instance.notes,
    };

MedicalRecordSummary _$MedicalRecordSummaryFromJson(
        Map<String, dynamic> json) =>
    MedicalRecordSummary(
      petId: json['petId'] as String,
      totalRecords: (json['totalRecords'] as num).toInt(),
      lastVisit: json['lastVisit'] == null
          ? null
          : DateTime.parse(json['lastVisit'] as String),
      activeMedications: (json['activeMedications'] as num).toInt(),
      upcomingVaccinations: (json['upcomingVaccinations'] as num).toInt(),
      overdueVaccinations: (json['overdueVaccinations'] as num).toInt(),
      recentDiagnoses: (json['recentDiagnoses'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MedicalRecordSummaryToJson(
        MedicalRecordSummary instance) =>
    <String, dynamic>{
      'petId': instance.petId,
      'totalRecords': instance.totalRecords,
      'lastVisit': instance.lastVisit?.toIso8601String(),
      'activeMedications': instance.activeMedications,
      'upcomingVaccinations': instance.upcomingVaccinations,
      'overdueVaccinations': instance.overdueVaccinations,
      'recentDiagnoses': instance.recentDiagnoses,
    };
