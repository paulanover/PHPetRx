import 'package:json_annotation/json_annotation.dart';

part 'pet.g.dart';

enum PetType {
  @JsonValue('dog')
  dog,
  @JsonValue('cat')
  cat,
  @JsonValue('bird')
  bird,
  @JsonValue('rabbit')
  rabbit,
  @JsonValue('fish')
  fish,
  @JsonValue('reptile')
  reptile,
  @JsonValue('other')
  other,
}

enum PetGender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female,
  @JsonValue('unknown')
  unknown,
}

@JsonSerializable()
class Pet {
  final String id;
  final String name;
  final PetType type;
  final String breed;
  final PetGender gender;
  final DateTime dateOfBirth;
  final double? weight;
  final String? color;
  final String? microchipId;
  final String? profilePicture;
  final String? notes;
  final String ownerId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Pet({
    required this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.gender,
    required this.dateOfBirth,
    this.weight,
    this.color,
    this.microchipId,
    this.profilePicture,
    this.notes,
    required this.ownerId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);
  Map<String, dynamic> toJson() => _$PetToJson(this);

  int get ageInYears {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month || 
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  String get ageString {
    final age = ageInYears;
    if (age == 0) {
      final months = DateTime.now().month - dateOfBirth.month;
      return months <= 0 ? 'Less than 1 month' : '$months month${months > 1 ? 's' : ''}';
    }
    return '$age year${age > 1 ? 's' : ''}';
  }

  Pet copyWith({
    String? id,
    String? name,
    PetType? type,
    String? breed,
    PetGender? gender,
    DateTime? dateOfBirth,
    double? weight,
    String? color,
    String? microchipId,
    String? profilePicture,
    String? notes,
    String? ownerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      breed: breed ?? this.breed,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      weight: weight ?? this.weight,
      color: color ?? this.color,
      microchipId: microchipId ?? this.microchipId,
      profilePicture: profilePicture ?? this.profilePicture,
      notes: notes ?? this.notes,
      ownerId: ownerId ?? this.ownerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@JsonSerializable()
class CreatePetRequest {
  final String name;
  final PetType type;
  final String breed;
  final PetGender gender;
  final DateTime dateOfBirth;
  final double? weight;
  final String? color;
  final String? microchipId;
  final String? notes;

  CreatePetRequest({
    required this.name,
    required this.type,
    required this.breed,
    required this.gender,
    required this.dateOfBirth,
    this.weight,
    this.color,
    this.microchipId,
    this.notes,
  });

  factory CreatePetRequest.fromJson(Map<String, dynamic> json) => _$CreatePetRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreatePetRequestToJson(this);
}
