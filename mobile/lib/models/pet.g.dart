// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pet _$PetFromJson(Map<String, dynamic> json) => Pet(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$PetTypeEnumMap, json['type']),
      breed: json['breed'] as String,
      gender: $enumDecode(_$PetGenderEnumMap, json['gender']),
      dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
      weight: (json['weight'] as num?)?.toDouble(),
      color: json['color'] as String?,
      microchipId: json['microchipId'] as String?,
      profilePicture: json['profilePicture'] as String?,
      notes: json['notes'] as String?,
      ownerId: json['ownerId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PetToJson(Pet instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$PetTypeEnumMap[instance.type]!,
      'breed': instance.breed,
      'gender': _$PetGenderEnumMap[instance.gender]!,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'weight': instance.weight,
      'color': instance.color,
      'microchipId': instance.microchipId,
      'profilePicture': instance.profilePicture,
      'notes': instance.notes,
      'ownerId': instance.ownerId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$PetTypeEnumMap = {
  PetType.dog: 'dog',
  PetType.cat: 'cat',
  PetType.bird: 'bird',
  PetType.rabbit: 'rabbit',
  PetType.fish: 'fish',
  PetType.reptile: 'reptile',
  PetType.other: 'other',
};

const _$PetGenderEnumMap = {
  PetGender.male: 'male',
  PetGender.female: 'female',
  PetGender.unknown: 'unknown',
};

CreatePetRequest _$CreatePetRequestFromJson(Map<String, dynamic> json) =>
    CreatePetRequest(
      name: json['name'] as String,
      type: $enumDecode(_$PetTypeEnumMap, json['type']),
      breed: json['breed'] as String,
      gender: $enumDecode(_$PetGenderEnumMap, json['gender']),
      dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
      weight: (json['weight'] as num?)?.toDouble(),
      color: json['color'] as String?,
      microchipId: json['microchipId'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CreatePetRequestToJson(CreatePetRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': _$PetTypeEnumMap[instance.type]!,
      'breed': instance.breed,
      'gender': _$PetGenderEnumMap[instance.gender]!,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'weight': instance.weight,
      'color': instance.color,
      'microchipId': instance.microchipId,
      'notes': instance.notes,
    };
