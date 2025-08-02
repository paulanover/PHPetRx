import 'package:json_annotation/json_annotation.dart';

part 'vet.g.dart';

enum VetSpecialty {
  @JsonValue('general')
  general,
  @JsonValue('surgery')
  surgery,
  @JsonValue('cardiology')
  cardiology,
  @JsonValue('dermatology')
  dermatology,
  @JsonValue('oncology')
  oncology,
  @JsonValue('orthopedics')
  orthopedics,
  @JsonValue('ophthalmology')
  ophthalmology,
  @JsonValue('dentistry')
  dentistry,
  @JsonValue('emergency')
  emergency,
}

@JsonSerializable()
class Vet {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String licenseNumber;
  final List<VetSpecialty> specialties;
  final int yearsOfExperience;
  final String clinicName;
  final String clinicAddress;
  final String? profilePicture;
  final String? bio;
  final double rating;
  final int reviewCount;
  final double consultationFee;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime updatedAt;

  Vet({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    required this.licenseNumber,
    required this.specialties,
    required this.yearsOfExperience,
    required this.clinicName,
    required this.clinicAddress,
    this.profilePicture,
    this.bio,
    required this.rating,
    required this.reviewCount,
    required this.consultationFee,
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Vet.fromJson(Map<String, dynamic> json) => _$VetFromJson(json);
  Map<String, dynamic> toJson() => _$VetToJson(this);

  String get fullName => '$firstName $lastName';
  
  String get specialtiesString => specialties
      .map((s) => s.name.toUpperCase())
      .join(', ');

  String get experienceString => '$yearsOfExperience year${yearsOfExperience != 1 ? 's' : ''} experience';

  Vet copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? licenseNumber,
    List<VetSpecialty>? specialties,
    int? yearsOfExperience,
    String? clinicName,
    String? clinicAddress,
    String? profilePicture,
    String? bio,
    double? rating,
    int? reviewCount,
    double? consultationFee,
    bool? isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vet(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      specialties: specialties ?? this.specialties,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      clinicName: clinicName ?? this.clinicName,
      clinicAddress: clinicAddress ?? this.clinicAddress,
      profilePicture: profilePicture ?? this.profilePicture,
      bio: bio ?? this.bio,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      consultationFee: consultationFee ?? this.consultationFee,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@JsonSerializable()
class VetSearchRequest {
  final String? location;
  final List<VetSpecialty>? specialties;
  final double? maxDistance;
  final double? minRating;
  final double? maxFee;
  final bool? availableOnly;

  VetSearchRequest({
    this.location,
    this.specialties,
    this.maxDistance,
    this.minRating,
    this.maxFee,
    this.availableOnly,
  });

  factory VetSearchRequest.fromJson(Map<String, dynamic> json) => _$VetSearchRequestFromJson(json);
  Map<String, dynamic> toJson() => _$VetSearchRequestToJson(this);
}
