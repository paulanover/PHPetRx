// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Appointment _$AppointmentFromJson(Map<String, dynamic> json) => Appointment(
      id: json['id'] as String,
      petId: json['petId'] as String,
      vetId: json['vetId'] as String,
      userId: json['userId'] as String,
      appointmentDate: DateTime.parse(json['appointmentDate'] as String),
      timeSlot: json['timeSlot'] as String,
      status: $enumDecode(_$AppointmentStatusEnumMap, json['status']),
      type: $enumDecode(_$AppointmentTypeEnumMap, json['type']),
      reason: json['reason'] as String?,
      notes: json['notes'] as String?,
      consultationFee: (json['consultationFee'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      petName: json['petName'] as String?,
      vetName: json['vetName'] as String?,
      vetClinic: json['vetClinic'] as String?,
    );

Map<String, dynamic> _$AppointmentToJson(Appointment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'petId': instance.petId,
      'vetId': instance.vetId,
      'userId': instance.userId,
      'appointmentDate': instance.appointmentDate.toIso8601String(),
      'timeSlot': instance.timeSlot,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
      'type': _$AppointmentTypeEnumMap[instance.type]!,
      'reason': instance.reason,
      'notes': instance.notes,
      'consultationFee': instance.consultationFee,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'petName': instance.petName,
      'vetName': instance.vetName,
      'vetClinic': instance.vetClinic,
    };

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.scheduled: 'scheduled',
  AppointmentStatus.confirmed: 'confirmed',
  AppointmentStatus.inProgress: 'in_progress',
  AppointmentStatus.completed: 'completed',
  AppointmentStatus.cancelled: 'cancelled',
  AppointmentStatus.noShow: 'no_show',
};

const _$AppointmentTypeEnumMap = {
  AppointmentType.checkup: 'checkup',
  AppointmentType.vaccination: 'vaccination',
  AppointmentType.surgery: 'surgery',
  AppointmentType.emergency: 'emergency',
  AppointmentType.consultation: 'consultation',
  AppointmentType.followUp: 'follow_up',
};

CreateAppointmentRequest _$CreateAppointmentRequestFromJson(
        Map<String, dynamic> json) =>
    CreateAppointmentRequest(
      petId: json['petId'] as String,
      vetId: json['vetId'] as String,
      appointmentDate: DateTime.parse(json['appointmentDate'] as String),
      timeSlot: json['timeSlot'] as String,
      type: $enumDecode(_$AppointmentTypeEnumMap, json['type']),
      reason: json['reason'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CreateAppointmentRequestToJson(
        CreateAppointmentRequest instance) =>
    <String, dynamic>{
      'petId': instance.petId,
      'vetId': instance.vetId,
      'appointmentDate': instance.appointmentDate.toIso8601String(),
      'timeSlot': instance.timeSlot,
      'type': _$AppointmentTypeEnumMap[instance.type]!,
      'reason': instance.reason,
      'notes': instance.notes,
    };

UpdateAppointmentRequest _$UpdateAppointmentRequestFromJson(
        Map<String, dynamic> json) =>
    UpdateAppointmentRequest(
      status: $enumDecodeNullable(_$AppointmentStatusEnumMap, json['status']),
      appointmentDate: json['appointmentDate'] == null
          ? null
          : DateTime.parse(json['appointmentDate'] as String),
      timeSlot: json['timeSlot'] as String?,
      reason: json['reason'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$UpdateAppointmentRequestToJson(
        UpdateAppointmentRequest instance) =>
    <String, dynamic>{
      'status': _$AppointmentStatusEnumMap[instance.status],
      'appointmentDate': instance.appointmentDate?.toIso8601String(),
      'timeSlot': instance.timeSlot,
      'reason': instance.reason,
      'notes': instance.notes,
    };

AvailableTimeSlot _$AvailableTimeSlotFromJson(Map<String, dynamic> json) =>
    AvailableTimeSlot(
      timeSlot: json['timeSlot'] as String,
      isAvailable: json['isAvailable'] as bool,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$AvailableTimeSlotToJson(AvailableTimeSlot instance) =>
    <String, dynamic>{
      'timeSlot': instance.timeSlot,
      'isAvailable': instance.isAvailable,
      'reason': instance.reason,
    };
