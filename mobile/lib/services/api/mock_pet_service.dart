import '../../models/pet.dart';

class MockPetService {
  static List<Pet> _mockPets = [
    Pet(
      id: 'pet-1',
      name: 'Buddy',
      type: PetType.dog,
      breed: 'Golden Retriever',
      gender: PetGender.male,
      dateOfBirth: DateTime(2020, 3, 15),
      weight: 25.5,
      color: 'Golden',
      microchipId: 'MC123456789',
      profilePicture: null,
      notes: 'Very friendly and loves to play fetch.',
      ownerId: 'mock-user-id',
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      updatedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Pet(
      id: 'pet-2',
      name: 'Whiskers',
      type: PetType.cat,
      breed: 'Persian',
      gender: PetGender.female,
      dateOfBirth: DateTime(2019, 8, 22),
      weight: 4.2,
      color: 'White',
      microchipId: 'MC987654321',
      profilePicture: null,
      notes: 'Indoor cat, loves to nap in sunny spots.',
      ownerId: 'mock-user-id',
      createdAt: DateTime.now().subtract(const Duration(days: 500)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  static Future<List<Pet>> getMockPets() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_mockPets);
  }

  static Future<Pet> getMockPet(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final pet = _mockPets.firstWhere(
      (pet) => pet.id == id,
      orElse: () => throw 'Pet not found',
    );
    return pet;
  }

  static Future<Pet> createMockPet(CreatePetRequest request) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newPet = Pet(
      id: 'pet-${DateTime.now().millisecondsSinceEpoch}',
      name: request.name,
      type: request.type,
      breed: request.breed,
      gender: request.gender,
      dateOfBirth: request.dateOfBirth,
      weight: request.weight,
      color: request.color,
      microchipId: request.microchipId,
      profilePicture: null,
      notes: request.notes,
      ownerId: 'mock-user-id',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    _mockPets.add(newPet);
    return newPet;
  }

  static Future<Pet> updateMockPet(String id, CreatePetRequest request) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    final index = _mockPets.indexWhere((pet) => pet.id == id);
    if (index == -1) {
      throw 'Pet not found';
    }
    
    final existingPet = _mockPets[index];
    final updatedPet = Pet(
      id: existingPet.id,
      name: request.name,
      type: request.type,
      breed: request.breed,
      gender: request.gender,
      dateOfBirth: request.dateOfBirth,
      weight: request.weight,
      color: request.color,
      microchipId: request.microchipId,
      profilePicture: existingPet.profilePicture,
      notes: request.notes,
      ownerId: existingPet.ownerId,
      createdAt: existingPet.createdAt,
      updatedAt: DateTime.now(),
    );
    
    _mockPets[index] = updatedPet;
    return updatedPet;
  }

  static Future<void> deleteMockPet(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final index = _mockPets.indexWhere((pet) => pet.id == id);
    if (index == -1) {
      throw 'Pet not found';
    }
    
    _mockPets.removeAt(index);
  }
}
