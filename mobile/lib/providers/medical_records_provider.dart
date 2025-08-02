import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/medical_record.dart';
import '../services/api/mock_medical_records_service.dart';
import '../constants/api_constants.dart';

// Mock mode toggle
const bool kUseMockMedicalRecords = true;

// Medical records list provider
final medicalRecordsProvider = StateNotifierProvider<MedicalRecordsNotifier, AsyncValue<List<MedicalRecord>>>((ref) {
  return MedicalRecordsNotifier();
});

// Medical records for specific pet
final petMedicalRecordsProvider = StateNotifierProvider.family<PetMedicalRecordsNotifier, AsyncValue<List<MedicalRecord>>, String>((ref, petId) {
  return PetMedicalRecordsNotifier(petId);
});

// Medical record summary for pet
final medicalRecordSummaryProvider = FutureProvider.family<MedicalRecordSummary, String>((ref, petId) async {
  return kUseMockMedicalRecords
      ? await MockMedicalRecordsService.getMedicalRecordSummary(petId)
      : throw UnimplementedError('Real API not implemented yet');
});

// Active medications for pet
final activeMedicationsProvider = FutureProvider.family<List<Medication>, String>((ref, petId) async {
  return kUseMockMedicalRecords
      ? await MockMedicalRecordsService.getActiveMedications(petId)
      : throw UnimplementedError('Real API not implemented yet');
});

// Vaccination history for pet
final vaccinationHistoryProvider = FutureProvider.family<List<Vaccination>, String>((ref, petId) async {
  return kUseMockMedicalRecords
      ? await MockMedicalRecordsService.getVaccinationHistory(petId)
      : throw UnimplementedError('Real API not implemented yet');
});

// Upcoming vaccinations for pet
final upcomingVaccinationsProvider = FutureProvider.family<List<Vaccination>, String>((ref, petId) async {
  return kUseMockMedicalRecords
      ? await MockMedicalRecordsService.getUpcomingVaccinations(petId)
      : throw UnimplementedError('Real API not implemented yet');
});

class MedicalRecordsNotifier extends StateNotifier<AsyncValue<List<MedicalRecord>>> {
  MedicalRecordsNotifier() : super(const AsyncValue.loading()) {
    loadMedicalRecords();
  }

  Future<void> loadMedicalRecords({
    String? petId,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      final records = kUseMockMedicalRecords
          ? await MockMedicalRecordsService.getMedicalRecords(
              petId: petId,
              fromDate: fromDate,
              toDate: toDate,
            )
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(records);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<MedicalRecord> createMedicalRecord(CreateMedicalRecordRequest request) async {
    print('DEBUG: MedicalRecordsNotifier.createMedicalRecord called');
    
    try {
      final newRecord = kUseMockMedicalRecords
          ? await MockMedicalRecordsService.createMedicalRecord(request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: Medical record created: ${newRecord.id}');
      
      // Add to existing records
      state.whenData((records) {
        state = AsyncValue.data([newRecord, ...records]);
      });
      
      return newRecord;
    } catch (error, stackTrace) {
      print('DEBUG: Error creating medical record: $error');
      rethrow;
    }
  }

  Future<void> deleteMedicalRecord(String id) async {
    try {
      if (kUseMockMedicalRecords) {
        await MockMedicalRecordsService.deleteMedicalRecord(id);
      } else {
        throw UnimplementedError('Real API not implemented yet');
      }
      
      // Remove from existing records
      state.whenData((records) {
        final updatedRecords = records.where((record) => record.id != id).toList();
        state = AsyncValue.data(updatedRecords);
      });
    } catch (error) {
      rethrow;
    }
  }

  void refresh() {
    loadMedicalRecords();
  }
}

class PetMedicalRecordsNotifier extends StateNotifier<AsyncValue<List<MedicalRecord>>> {
  final String petId;
  
  PetMedicalRecordsNotifier(this.petId) : super(const AsyncValue.loading()) {
    loadPetMedicalRecords();
  }

  Future<void> loadPetMedicalRecords({
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      final records = kUseMockMedicalRecords
          ? await MockMedicalRecordsService.getMedicalRecords(
              petId: petId,
              fromDate: fromDate,
              toDate: toDate,
            )
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(records);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  void refresh() {
    loadPetMedicalRecords();
  }
}

// Helper providers
final petHealthStatusProvider = Provider.family<String, String>((ref, petId) {
  final summaryAsync = ref.watch(medicalRecordSummaryProvider(petId));
  
  return summaryAsync.when(
    loading: () => 'Loading...',
    error: (error, stack) => 'Unknown',
    data: (summary) {
      if (summary.overdueVaccinations > 0) {
        return 'Needs Attention';
      } else if (summary.upcomingVaccinations > 0) {
        return 'Upcoming Care';
      } else if (summary.hasRecentActivity) {
        return 'Recently Seen';
      } else {
        return 'Healthy';
      }
    },
  );
});

final petHealthStatusColorProvider = Provider.family<String, String>((ref, petId) {
  final status = ref.watch(petHealthStatusProvider(petId));
  
  switch (status) {
    case 'Needs Attention':
      return 'red';
    case 'Upcoming Care':
      return 'orange';
    case 'Recently Seen':
      return 'green';
    case 'Healthy':
      return 'blue';
    default:
      return 'grey';
  }
});
