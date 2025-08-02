import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/appointment.dart';
import '../services/api/mock_appointment_service.dart';
import '../constants/api_constants.dart';

// Mock mode toggle
const bool kUseMockAppointments = true;

// Appointments list provider
final appointmentsProvider = StateNotifierProvider<AppointmentsNotifier, AsyncValue<List<Appointment>>>((ref) {
  return AppointmentsNotifier();
});

// Appointment filters provider
final appointmentFiltersProvider = StateNotifierProvider<AppointmentFiltersNotifier, AppointmentFilters>((ref) {
  return AppointmentFiltersNotifier();
});

// Available time slots provider
final availableTimeSlotsProvider = FutureProvider.family<List<AvailableTimeSlot>, TimeSlotRequest>((ref, request) async {
  if (kUseMockAppointments) {
    return MockAppointmentService.getAvailableTimeSlots(request.vetId, request.date);
  }
  // TODO: Implement real API call
  throw UnimplementedError('Real API not implemented yet');
});

class AppointmentsNotifier extends StateNotifier<AsyncValue<List<Appointment>>> {
  AppointmentsNotifier() : super(const AsyncValue.loading()) {
    loadAppointments();
  }

  Future<void> loadAppointments({
    AppointmentStatus? status,
    bool? upcoming,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      final appointments = kUseMockAppointments
          ? await MockAppointmentService.getAppointments(status: status, upcoming: upcoming)
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(appointments);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<Appointment> createAppointment(CreateAppointmentRequest request) async {
    print('DEBUG: AppointmentProvider.createAppointment called');
    print('DEBUG: Request: ${request.toJson()}');
    
    try {
      final newAppointment = kUseMockAppointments
          ? await MockAppointmentService.createAppointment(request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: New appointment created: ${newAppointment.toJson()}');
      
      // Add to existing appointments
      state.whenData((appointments) {
        print('DEBUG: Adding to existing ${appointments.length} appointments');
        state = AsyncValue.data([newAppointment, ...appointments]);
        print('DEBUG: State updated with ${[newAppointment, ...appointments].length} appointments');
      });
      
      return newAppointment;
    } catch (error, stackTrace) {
      print('DEBUG: Error creating appointment: $error');
      print('DEBUG: Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<void> updateAppointment(String appointmentId, UpdateAppointmentRequest request) async {
    print('DEBUG: AppointmentProvider.updateAppointment called');
    print('DEBUG: Appointment ID: $appointmentId');
    print('DEBUG: Request: ${request.toJson()}');
    
    try {
      final updatedAppointment = kUseMockAppointments
          ? await MockAppointmentService.updateAppointment(appointmentId, request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: Appointment updated: ${updatedAppointment.toJson()}');
      
      // Update in existing appointments
      state.whenData((appointments) {
        final updatedAppointments = appointments.map((appointment) {
          return appointment.id == appointmentId ? updatedAppointment : appointment;
        }).toList();
        state = AsyncValue.data(updatedAppointments);
        print('DEBUG: State updated with appointment status: ${updatedAppointment.status}');
      });
    } catch (error) {
      rethrow;
    }
  }

  Future<void> cancelAppointment(String id) async {
    try {
      if (kUseMockAppointments) {
        await MockAppointmentService.cancelAppointment(id);
      } else {
        throw UnimplementedError('Real API not implemented yet');
      }
      
      // Update status in current list
      state.whenData((appointments) {
        final updatedList = appointments.map((apt) {
          return apt.id == id 
              ? apt.copyWith(status: AppointmentStatus.cancelled, updatedAt: DateTime.now())
              : apt;
        }).toList();
        state = AsyncValue.data(updatedList);
      });
    } catch (error) {
      rethrow;
    }
  }

  void refresh() {
    loadAppointments();
  }
}

class AppointmentFiltersNotifier extends StateNotifier<AppointmentFilters> {
  AppointmentFiltersNotifier() : super(const AppointmentFilters());

  void updateStatus(AppointmentStatus? status) {
    state = state.copyWith(status: status);
  }

  void updateUpcoming(bool? upcoming) {
    state = state.copyWith(upcoming: upcoming);
  }

  void updateType(AppointmentType? type) {
    state = state.copyWith(type: type);
  }

  void reset() {
    state = const AppointmentFilters();
  }
}

class AppointmentFilters {
  final AppointmentStatus? status;
  final bool? upcoming;
  final AppointmentType? type;

  const AppointmentFilters({
    this.status,
    this.upcoming,
    this.type,
  });

  AppointmentFilters copyWith({
    AppointmentStatus? status,
    bool? upcoming,
    AppointmentType? type,
  }) {
    return AppointmentFilters(
      status: status ?? this.status,
      upcoming: upcoming ?? this.upcoming,
      type: type ?? this.type,
    );
  }

  bool get hasActiveFilters {
    return status != null || upcoming != null || type != null;
  }
}

class TimeSlotRequest {
  final String vetId;
  final DateTime date;

  const TimeSlotRequest({
    required this.vetId,
    required this.date,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TimeSlotRequest &&
        other.vetId == vetId &&
        other.date == date;
  }

  @override
  int get hashCode => vetId.hashCode ^ date.hashCode;
}
