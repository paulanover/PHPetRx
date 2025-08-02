import 'package:json_annotation/json_annotation.dart';

part 'appointment.g.dart';

@JsonSerializable()
class Appointment {
  final String id;
  final String petId;
  final String vetId;
  final String userId;
  final DateTime appointmentDate;
  final String timeSlot;
  final AppointmentStatus status;
  final AppointmentType type;
  final String? reason;
  final String? notes;
  final double consultationFee;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  // Populated fields (not stored in appointment table)
  final String? petName;
  final String? vetName;
  final String? vetClinic;

  const Appointment({
    required this.id,
    required this.petId,
    required this.vetId,
    required this.userId,
    required this.appointmentDate,
    required this.timeSlot,
    required this.status,
    required this.type,
    this.reason,
    this.notes,
    required this.consultationFee,
    required this.createdAt,
    required this.updatedAt,
    this.petName,
    this.vetName,
    this.vetClinic,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);
  Map<String, dynamic> toJson() => _$AppointmentToJson(this);

  Appointment copyWith({
    String? id,
    String? petId,
    String? vetId,
    String? userId,
    DateTime? appointmentDate,
    String? timeSlot,
    AppointmentStatus? status,
    AppointmentType? type,
    String? reason,
    String? notes,
    double? consultationFee,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? petName,
    String? vetName,
    String? vetClinic,
  }) {
    return Appointment(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      vetId: vetId ?? this.vetId,
      userId: userId ?? this.userId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      timeSlot: timeSlot ?? this.timeSlot,
      status: status ?? this.status,
      type: type ?? this.type,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
      consultationFee: consultationFee ?? this.consultationFee,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      petName: petName ?? this.petName,
      vetName: vetName ?? this.vetName,
      vetClinic: vetClinic ?? this.vetClinic,
    );
  }

  String get statusDisplayName {
    switch (status) {
      case AppointmentStatus.scheduled:
        return 'Scheduled';
      case AppointmentStatus.confirmed:
        return 'Confirmed';
      case AppointmentStatus.inProgress:
        return 'In Progress';
      case AppointmentStatus.completed:
        return 'Completed';
      case AppointmentStatus.cancelled:
        return 'Cancelled';
      case AppointmentStatus.noShow:
        return 'No Show';
    }
  }

  String get typeDisplayName {
    switch (type) {
      case AppointmentType.checkup:
        return 'General Checkup';
      case AppointmentType.vaccination:
        return 'Vaccination';
      case AppointmentType.surgery:
        return 'Surgery';
      case AppointmentType.emergency:
        return 'Emergency';
      case AppointmentType.consultation:
        return 'Consultation';
      case AppointmentType.followUp:
        return 'Follow-up';
    }
  }

  bool get canBeCancelled {
    return status == AppointmentStatus.scheduled || status == AppointmentStatus.confirmed;
  }

  bool get isUpcoming {
    return appointmentDate.isAfter(DateTime.now()) && 
           (status == AppointmentStatus.scheduled || status == AppointmentStatus.confirmed);
  }

  bool get isPast {
    return appointmentDate.isBefore(DateTime.now()) || 
           status == AppointmentStatus.completed ||
           status == AppointmentStatus.cancelled ||
           status == AppointmentStatus.noShow;
  }
}

@JsonEnum()
enum AppointmentStatus {
  @JsonValue('scheduled')
  scheduled,
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('no_show')
  noShow,
}

@JsonEnum()
enum AppointmentType {
  @JsonValue('checkup')
  checkup,
  @JsonValue('vaccination')
  vaccination,
  @JsonValue('surgery')
  surgery,
  @JsonValue('emergency')
  emergency,
  @JsonValue('consultation')
  consultation,
  @JsonValue('follow_up')
  followUp,
}

@JsonSerializable()
class CreateAppointmentRequest {
  final String petId;
  final String vetId;
  final DateTime appointmentDate;
  final String timeSlot;
  final AppointmentType type;
  final String? reason;
  final String? notes;

  const CreateAppointmentRequest({
    required this.petId,
    required this.vetId,
    required this.appointmentDate,
    required this.timeSlot,
    required this.type,
    this.reason,
    this.notes,
  });

  factory CreateAppointmentRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateAppointmentRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateAppointmentRequestToJson(this);
}

@JsonSerializable()
class UpdateAppointmentRequest {
  final AppointmentStatus? status;
  final DateTime? appointmentDate;
  final String? timeSlot;
  final String? reason;
  final String? notes;

  const UpdateAppointmentRequest({
    this.status,
    this.appointmentDate,
    this.timeSlot,
    this.reason,
    this.notes,
  });

  factory UpdateAppointmentRequest.fromJson(Map<String, dynamic> json) => 
      _$UpdateAppointmentRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateAppointmentRequestToJson(this);
}



@JsonSerializable()
class AvailableTimeSlot {
  final String timeSlot;
  final bool isAvailable;
  final String? reason;

  const AvailableTimeSlot({
    required this.timeSlot,
    required this.isAvailable,
    this.reason,
  });

  factory AvailableTimeSlot.fromJson(Map<String, dynamic> json) => 
      _$AvailableTimeSlotFromJson(json);
  Map<String, dynamic> toJson() => _$AvailableTimeSlotToJson(this);
}
