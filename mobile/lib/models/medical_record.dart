import 'package:json_annotation/json_annotation.dart';

part 'medical_record.g.dart';

@JsonSerializable()
class MedicalRecord {
  final String id;
  final String petId;
  final String vetId;
  final String? appointmentId;
  final DateTime visitDate;
  final String diagnosis;
  final String treatment;
  final String? notes;
  final List<String> symptoms;
  final List<Medication> medications;
  final List<Vaccination> vaccinations;
  final double? weight;
  final double? temperature;
  final String? bloodPressure;
  final String? heartRate;
  final List<String> attachments;
  final DateTime createdAt;
  final DateTime updatedAt;

  const MedicalRecord({
    required this.id,
    required this.petId,
    required this.vetId,
    this.appointmentId,
    required this.visitDate,
    required this.diagnosis,
    required this.treatment,
    this.notes,
    required this.symptoms,
    required this.medications,
    required this.vaccinations,
    this.weight,
    this.temperature,
    this.bloodPressure,
    this.heartRate,
    required this.attachments,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MedicalRecord.fromJson(Map<String, dynamic> json) => 
      _$MedicalRecordFromJson(json);
  Map<String, dynamic> toJson() => _$MedicalRecordToJson(this);

  MedicalRecord copyWith({
    String? id,
    String? petId,
    String? vetId,
    String? appointmentId,
    DateTime? visitDate,
    String? diagnosis,
    String? treatment,
    String? notes,
    List<String>? symptoms,
    List<Medication>? medications,
    List<Vaccination>? vaccinations,
    double? weight,
    double? temperature,
    String? bloodPressure,
    String? heartRate,
    List<String>? attachments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MedicalRecord(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      vetId: vetId ?? this.vetId,
      appointmentId: appointmentId ?? this.appointmentId,
      visitDate: visitDate ?? this.visitDate,
      diagnosis: diagnosis ?? this.diagnosis,
      treatment: treatment ?? this.treatment,
      notes: notes ?? this.notes,
      symptoms: symptoms ?? this.symptoms,
      medications: medications ?? this.medications,
      vaccinations: vaccinations ?? this.vaccinations,
      weight: weight ?? this.weight,
      temperature: temperature ?? this.temperature,
      bloodPressure: bloodPressure ?? this.bloodPressure,
      heartRate: heartRate ?? this.heartRate,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get hasVitals => weight != null || temperature != null || 
                       bloodPressure != null || heartRate != null;
  bool get hasAttachments => attachments.isNotEmpty;
  bool get hasMedications => medications.isNotEmpty;
  bool get hasVaccinations => vaccinations.isNotEmpty;
}

@JsonSerializable()
class Medication {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String duration;
  final String? instructions;
  final DateTime startDate;
  final DateTime? endDate;
  final MedicationStatus status;

  const Medication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.duration,
    this.instructions,
    required this.startDate,
    this.endDate,
    required this.status,
  });

  factory Medication.fromJson(Map<String, dynamic> json) => 
      _$MedicationFromJson(json);
  Map<String, dynamic> toJson() => _$MedicationToJson(this);

  String get statusDisplayName {
    switch (status) {
      case MedicationStatus.active:
        return 'Active';
      case MedicationStatus.completed:
        return 'Completed';
      case MedicationStatus.discontinued:
        return 'Discontinued';
      case MedicationStatus.paused:
        return 'Paused';
    }
  }

  bool get isActive => status == MedicationStatus.active;
  bool get isCompleted => status == MedicationStatus.completed;
}

@JsonEnum()
enum MedicationStatus {
  @JsonValue('active')
  active,
  @JsonValue('completed')
  completed,
  @JsonValue('discontinued')
  discontinued,
  @JsonValue('paused')
  paused,
}

@JsonSerializable()
class Vaccination {
  final String id;
  final String name;
  final String vaccine;
  final DateTime administeredDate;
  final DateTime? nextDueDate;
  final String? batchNumber;
  final String? manufacturer;
  final String? notes;
  final VaccinationStatus status;

  const Vaccination({
    required this.id,
    required this.name,
    required this.vaccine,
    required this.administeredDate,
    this.nextDueDate,
    this.batchNumber,
    this.manufacturer,
    this.notes,
    required this.status,
  });

  factory Vaccination.fromJson(Map<String, dynamic> json) => 
      _$VaccinationFromJson(json);
  Map<String, dynamic> toJson() => _$VaccinationToJson(this);

  String get statusDisplayName {
    switch (status) {
      case VaccinationStatus.current:
        return 'Current';
      case VaccinationStatus.overdue:
        return 'Overdue';
      case VaccinationStatus.upcoming:
        return 'Upcoming';
      case VaccinationStatus.expired:
        return 'Expired';
    }
  }

  bool get isCurrent => status == VaccinationStatus.current;
  bool get isOverdue => status == VaccinationStatus.overdue;
  bool get isUpcoming => status == VaccinationStatus.upcoming;
  
  int get daysUntilDue {
    if (nextDueDate == null) return 0;
    return nextDueDate!.difference(DateTime.now()).inDays;
  }
}

@JsonEnum()
enum VaccinationStatus {
  @JsonValue('current')
  current,
  @JsonValue('overdue')
  overdue,
  @JsonValue('upcoming')
  upcoming,
  @JsonValue('expired')
  expired,
}

@JsonSerializable()
class VitalSigns {
  final double? weight;
  final double? temperature;
  final String? bloodPressure;
  final String? heartRate;
  final String? respiratoryRate;
  final DateTime measuredAt;
  final String? notes;

  const VitalSigns({
    this.weight,
    this.temperature,
    this.bloodPressure,
    this.heartRate,
    this.respiratoryRate,
    required this.measuredAt,
    this.notes,
  });

  factory VitalSigns.fromJson(Map<String, dynamic> json) => 
      _$VitalSignsFromJson(json);
  Map<String, dynamic> toJson() => _$VitalSignsToJson(this);

  bool get hasAnyVitals => weight != null || temperature != null || 
                          bloodPressure != null || heartRate != null || 
                          respiratoryRate != null;
}

@JsonSerializable()
class CreateMedicalRecordRequest {
  final String petId;
  final String vetId;
  final String? appointmentId;
  final DateTime visitDate;
  final String diagnosis;
  final String treatment;
  final String? notes;
  final List<String> symptoms;
  final List<CreateMedicationRequest> medications;
  final List<CreateVaccinationRequest> vaccinations;
  final VitalSigns? vitals;

  const CreateMedicalRecordRequest({
    required this.petId,
    required this.vetId,
    this.appointmentId,
    required this.visitDate,
    required this.diagnosis,
    required this.treatment,
    this.notes,
    required this.symptoms,
    required this.medications,
    required this.vaccinations,
    this.vitals,
  });

  factory CreateMedicalRecordRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateMedicalRecordRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateMedicalRecordRequestToJson(this);
}

@JsonSerializable()
class CreateMedicationRequest {
  final String name;
  final String dosage;
  final String frequency;
  final String duration;
  final String? instructions;
  final DateTime startDate;
  final DateTime? endDate;

  const CreateMedicationRequest({
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.duration,
    this.instructions,
    required this.startDate,
    this.endDate,
  });

  factory CreateMedicationRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateMedicationRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateMedicationRequestToJson(this);
}

@JsonSerializable()
class CreateVaccinationRequest {
  final String name;
  final String vaccine;
  final DateTime administeredDate;
  final DateTime? nextDueDate;
  final String? batchNumber;
  final String? manufacturer;
  final String? notes;

  const CreateVaccinationRequest({
    required this.name,
    required this.vaccine,
    required this.administeredDate,
    this.nextDueDate,
    this.batchNumber,
    this.manufacturer,
    this.notes,
  });

  factory CreateVaccinationRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateVaccinationRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateVaccinationRequestToJson(this);
}

@JsonSerializable()
class MedicalRecordSummary {
  final String petId;
  final int totalRecords;
  final DateTime? lastVisit;
  final int activeMedications;
  final int upcomingVaccinations;
  final int overdueVaccinations;
  final List<String> recentDiagnoses;

  const MedicalRecordSummary({
    required this.petId,
    required this.totalRecords,
    this.lastVisit,
    required this.activeMedications,
    required this.upcomingVaccinations,
    required this.overdueVaccinations,
    required this.recentDiagnoses,
  });

  factory MedicalRecordSummary.fromJson(Map<String, dynamic> json) => 
      _$MedicalRecordSummaryFromJson(json);
  Map<String, dynamic> toJson() => _$MedicalRecordSummaryToJson(this);

  bool get hasRecentActivity => lastVisit != null && 
      DateTime.now().difference(lastVisit!).inDays <= 30;
  bool get needsAttention => overdueVaccinations > 0;
}
