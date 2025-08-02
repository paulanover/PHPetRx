import '../../models/vet.dart';

class MockVetService {
  static List<Vet> _mockVets = [
    Vet(
      id: 'vet-1',
      firstName: 'Dr. Sarah',
      lastName: 'Johnson',
      email: 'sarah.johnson@vetclinic.com',
      phoneNumber: '+1-555-0123',
      licenseNumber: 'VET123456',
      specialties: [VetSpecialty.general, VetSpecialty.surgery],
      yearsOfExperience: 8,
      clinicName: 'Happy Paws Veterinary Clinic',
      clinicAddress: '123 Main Street, Pet City, PC 12345',
      profilePicture: null,
      bio: 'Passionate veterinarian with expertise in general practice and surgical procedures. Dedicated to providing compassionate care for all animals.',
      rating: 4.8,
      reviewCount: 127,
      consultationFee: 75.0,
      isAvailable: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1000)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Vet(
      id: 'vet-2',
      firstName: 'Dr. Michael',
      lastName: 'Chen',
      email: 'michael.chen@animalcare.com',
      phoneNumber: '+1-555-0456',
      licenseNumber: 'VET789012',
      specialties: [VetSpecialty.cardiology, VetSpecialty.emergency],
      yearsOfExperience: 12,
      clinicName: 'Advanced Animal Care Center',
      clinicAddress: '456 Oak Avenue, Animal Town, AT 67890',
      profilePicture: null,
      bio: 'Specialized in cardiac care and emergency medicine. Available 24/7 for critical cases.',
      rating: 4.9,
      reviewCount: 203,
      consultationFee: 120.0,
      isAvailable: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1200)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Vet(
      id: 'vet-3',
      firstName: 'Dr. Emily',
      lastName: 'Rodriguez',
      email: 'emily.rodriguez@petcare.com',
      phoneNumber: '+1-555-0789',
      licenseNumber: 'VET345678',
      specialties: [VetSpecialty.dermatology, VetSpecialty.dentistry],
      yearsOfExperience: 6,
      clinicName: 'Gentle Pet Care',
      clinicAddress: '789 Pine Road, Furry Hills, FH 13579',
      profilePicture: null,
      bio: 'Expert in skin conditions and dental health. Gentle approach with anxious pets.',
      rating: 4.7,
      reviewCount: 89,
      consultationFee: 90.0,
      isAvailable: false,
      createdAt: DateTime.now().subtract(const Duration(days: 800)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Vet(
      id: 'vet-4',
      firstName: 'Dr. James',
      lastName: 'Wilson',
      email: 'james.wilson@vetspecialists.com',
      phoneNumber: '+1-555-0321',
      licenseNumber: 'VET901234',
      specialties: [VetSpecialty.orthopedics, VetSpecialty.surgery],
      yearsOfExperience: 15,
      clinicName: 'Veterinary Specialists Group',
      clinicAddress: '321 Cedar Lane, Pet Valley, PV 24680',
      profilePicture: null,
      bio: 'Orthopedic specialist with extensive experience in complex surgical procedures.',
      rating: 4.9,
      reviewCount: 156,
      consultationFee: 150.0,
      isAvailable: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1500)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Vet(
      id: 'vet-5',
      firstName: 'Dr. Lisa',
      lastName: 'Thompson',
      email: 'lisa.thompson@eyecare.vet',
      phoneNumber: '+1-555-0654',
      licenseNumber: 'VET567890',
      specialties: [VetSpecialty.ophthalmology],
      yearsOfExperience: 10,
      clinicName: 'Pet Eye Care Center',
      clinicAddress: '654 Maple Drive, Vision City, VC 97531',
      profilePicture: null,
      bio: 'Dedicated to preserving and restoring vision in pets. State-of-the-art equipment.',
      rating: 4.6,
      reviewCount: 72,
      consultationFee: 110.0,
      isAvailable: true,
      createdAt: DateTime.now().subtract(const Duration(days: 900)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  static Future<List<Vet>> searchMockVets({
    String? location,
    List<VetSpecialty>? specialties,
    double? maxDistance,
    double? minRating,
    double? maxFee,
    bool? availableOnly,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    List<Vet> results = List.from(_mockVets);

    // Filter by availability
    if (availableOnly == true) {
      results = results.where((vet) => vet.isAvailable).toList();
    }

    // Filter by specialties
    if (specialties != null && specialties.isNotEmpty) {
      results = results.where((vet) {
        return vet.specialties.any((specialty) => specialties.contains(specialty));
      }).toList();
    }

    // Filter by minimum rating
    if (minRating != null) {
      results = results.where((vet) => vet.rating >= minRating).toList();
    }

    // Filter by maximum fee
    if (maxFee != null) {
      results = results.where((vet) => vet.consultationFee <= maxFee).toList();
    }

    // Sort by rating (highest first)
    results.sort((a, b) => b.rating.compareTo(a.rating));

    return results;
  }

  static Future<List<Vet>> getAllMockVets() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(_mockVets);
  }

  static Future<Vet> getMockVet(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final vet = _mockVets.firstWhere(
      (vet) => vet.id == id,
      orElse: () => throw 'Veterinarian not found',
    );
    return vet;
  }
}
