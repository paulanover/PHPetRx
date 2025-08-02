// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vet _$VetFromJson(Map<String, dynamic> json) => Vet(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      licenseNumber: json['licenseNumber'] as String,
      specialties: (json['specialties'] as List<dynamic>)
          .map((e) => $enumDecode(_$VetSpecialtyEnumMap, e))
          .toList(),
      yearsOfExperience: (json['yearsOfExperience'] as num).toInt(),
      clinicName: json['clinicName'] as String,
      clinicAddress: json['clinicAddress'] as String,
      profilePicture: json['profilePicture'] as String?,
      bio: json['bio'] as String?,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: (json['reviewCount'] as num).toInt(),
      consultationFee: (json['consultationFee'] as num).toDouble(),
      isAvailable: json['isAvailable'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$VetToJson(Vet instance) => <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'licenseNumber': instance.licenseNumber,
      'specialties':
          instance.specialties.map((e) => _$VetSpecialtyEnumMap[e]!).toList(),
      'yearsOfExperience': instance.yearsOfExperience,
      'clinicName': instance.clinicName,
      'clinicAddress': instance.clinicAddress,
      'profilePicture': instance.profilePicture,
      'bio': instance.bio,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'consultationFee': instance.consultationFee,
      'isAvailable': instance.isAvailable,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$VetSpecialtyEnumMap = {
  VetSpecialty.general: 'general',
  VetSpecialty.surgery: 'surgery',
  VetSpecialty.cardiology: 'cardiology',
  VetSpecialty.dermatology: 'dermatology',
  VetSpecialty.oncology: 'oncology',
  VetSpecialty.orthopedics: 'orthopedics',
  VetSpecialty.ophthalmology: 'ophthalmology',
  VetSpecialty.dentistry: 'dentistry',
  VetSpecialty.emergency: 'emergency',
};

VetSearchRequest _$VetSearchRequestFromJson(Map<String, dynamic> json) =>
    VetSearchRequest(
      location: json['location'] as String?,
      specialties: (json['specialties'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$VetSpecialtyEnumMap, e))
          .toList(),
      maxDistance: (json['maxDistance'] as num?)?.toDouble(),
      minRating: (json['minRating'] as num?)?.toDouble(),
      maxFee: (json['maxFee'] as num?)?.toDouble(),
      availableOnly: json['availableOnly'] as bool?,
    );

Map<String, dynamic> _$VetSearchRequestToJson(VetSearchRequest instance) =>
    <String, dynamic>{
      'location': instance.location,
      'specialties':
          instance.specialties?.map((e) => _$VetSpecialtyEnumMap[e]!).toList(),
      'maxDistance': instance.maxDistance,
      'minRating': instance.minRating,
      'maxFee': instance.maxFee,
      'availableOnly': instance.availableOnly,
    };
