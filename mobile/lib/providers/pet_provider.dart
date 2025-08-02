import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pet.dart';
import '../services/api/pet_service.dart';
import '../services/api/mock_pet_service.dart';
import 'auth_provider.dart';

// Use mock data for development
const bool kUseMockPets = true;

// Pet state
enum PetStatus { initial, loading, loaded, error }

class PetState {
  final PetStatus status;
  final List<Pet> pets;
  final String? error;

  PetState({
    required this.status,
    this.pets = const [],
    this.error,
  });

  PetState copyWith({
    PetStatus? status,
    List<Pet>? pets,
    String? error,
  }) {
    return PetState(
      status: status ?? this.status,
      pets: pets ?? this.pets,
      error: error ?? this.error,
    );
  }
}

// Pet notifier
class PetNotifier extends StateNotifier<PetState> {
  final PetRepository? _petRepository;

  PetNotifier(this._petRepository) : super(PetState(status: PetStatus.initial));

  Future<void> loadPets() async {
    state = state.copyWith(status: PetStatus.loading, error: null);

    try {
      final List<Pet> pets;
      
      if (kUseMockPets) {
        pets = await MockPetService.getMockPets();
      } else {
        pets = await _petRepository!.getPets();
      }

      state = state.copyWith(
        status: PetStatus.loaded,
        pets: pets,
      );
    } catch (e) {
      state = state.copyWith(
        status: PetStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> createPet(CreatePetRequest request) async {
    state = state.copyWith(status: PetStatus.loading, error: null);

    try {
      final Pet newPet;
      
      if (kUseMockPets) {
        newPet = await MockPetService.createMockPet(request);
      } else {
        newPet = await _petRepository!.createPet(request);
      }

      final updatedPets = [...state.pets, newPet];
      state = state.copyWith(
        status: PetStatus.loaded,
        pets: updatedPets,
      );
    } catch (e) {
      state = state.copyWith(
        status: PetStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> updatePet(String id, CreatePetRequest request) async {
    state = state.copyWith(status: PetStatus.loading, error: null);

    try {
      final Pet updatedPet;
      
      if (kUseMockPets) {
        updatedPet = await MockPetService.updateMockPet(id, request);
      } else {
        updatedPet = await _petRepository!.updatePet(id, request);
      }

      final updatedPets = state.pets.map((pet) {
        return pet.id == id ? updatedPet : pet;
      }).toList();

      state = state.copyWith(
        status: PetStatus.loaded,
        pets: updatedPets,
      );
    } catch (e) {
      state = state.copyWith(
        status: PetStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> deletePet(String id) async {
    state = state.copyWith(status: PetStatus.loading, error: null);

    try {
      if (kUseMockPets) {
        await MockPetService.deleteMockPet(id);
      } else {
        await _petRepository!.deletePet(id);
      }

      final updatedPets = state.pets.where((pet) => pet.id != id).toList();
      state = state.copyWith(
        status: PetStatus.loaded,
        pets: updatedPets,
      );
    } catch (e) {
      state = state.copyWith(
        status: PetStatus.error,
        error: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final petServiceProvider = Provider<PetService>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return PetService(apiClient.dio);
});

final petRepositoryProvider = Provider<PetRepository>((ref) {
  final petService = ref.watch(petServiceProvider);
  return PetRepository(petService);
});

final petProvider = StateNotifierProvider<PetNotifier, PetState>((ref) {
  final petRepository = kUseMockPets ? null : ref.watch(petRepositoryProvider);
  return PetNotifier(petRepository);
});

// Convenience providers
final petsListProvider = Provider<List<Pet>>((ref) {
  return ref.watch(petProvider).pets;
});

final petByIdProvider = Provider.family<Pet?, String>((ref, id) {
  final pets = ref.watch(petsListProvider);
  try {
    return pets.firstWhere((pet) => pet.id == id);
  } catch (e) {
    return null;
  }
});
