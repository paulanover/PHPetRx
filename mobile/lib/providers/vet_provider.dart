import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/vet.dart';
import '../services/api/mock_vet_service.dart';

// Use mock data for development
const bool kUseMockVets = true;

// Vet state
enum VetStatus { initial, loading, loaded, error }

class VetState {
  final VetStatus status;
  final List<Vet> vets;
  final String? error;
  final VetSearchRequest? lastSearchRequest;

  VetState({
    required this.status,
    this.vets = const [],
    this.error,
    this.lastSearchRequest,
  });

  VetState copyWith({
    VetStatus? status,
    List<Vet>? vets,
    String? error,
    VetSearchRequest? lastSearchRequest,
  }) {
    return VetState(
      status: status ?? this.status,
      vets: vets ?? this.vets,
      error: error ?? this.error,
      lastSearchRequest: lastSearchRequest ?? this.lastSearchRequest,
    );
  }
}

// Vet notifier
class VetNotifier extends StateNotifier<VetState> {
  VetNotifier() : super(VetState(status: VetStatus.initial));

  Future<void> loadAllVets() async {
    state = state.copyWith(status: VetStatus.loading, error: null);

    try {
      final List<Vet> vets;
      
      if (kUseMockVets) {
        vets = await MockVetService.getAllMockVets();
      } else {
        // TODO: Implement real API call
        throw 'Real API not implemented yet';
      }

      state = state.copyWith(
        status: VetStatus.loaded,
        vets: vets,
      );
    } catch (e) {
      state = state.copyWith(
        status: VetStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> searchVets(VetSearchRequest request) async {
    state = state.copyWith(status: VetStatus.loading, error: null);

    try {
      final List<Vet> vets;
      
      if (kUseMockVets) {
        vets = await MockVetService.searchMockVets(
          location: request.location,
          specialties: request.specialties,
          maxDistance: request.maxDistance,
          minRating: request.minRating,
          maxFee: request.maxFee,
          availableOnly: request.availableOnly,
        );
      } else {
        // TODO: Implement real API call
        throw 'Real API not implemented yet';
      }

      state = state.copyWith(
        status: VetStatus.loaded,
        vets: vets,
        lastSearchRequest: request,
      );
    } catch (e) {
      state = state.copyWith(
        status: VetStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> refreshVets() async {
    if (state.lastSearchRequest != null) {
      await searchVets(state.lastSearchRequest!);
    } else {
      await loadAllVets();
    }
  }

  void clearSearch() {
    loadAllVets();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final vetProvider = StateNotifierProvider<VetNotifier, VetState>((ref) {
  return VetNotifier();
});

// Convenience providers
final vetsListProvider = Provider<List<Vet>>((ref) {
  return ref.watch(vetProvider).vets;
});

final availableVetsProvider = Provider<List<Vet>>((ref) {
  final vets = ref.watch(vetsListProvider);
  return vets.where((vet) => vet.isAvailable).toList();
});

final vetByIdProvider = Provider.family<Vet?, String>((ref, id) {
  final vets = ref.watch(vetsListProvider);
  try {
    return vets.firstWhere((vet) => vet.id == id);
  } catch (e) {
    return null;
  }
});
