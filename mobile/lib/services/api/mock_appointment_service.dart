import '../../../models/appointment.dart';

class MockAppointmentService {
  static final List<Appointment> _appointments = [
    Appointment(
      id: '1',
      petId: '1',
      vetId: '1',
      userId: 'demo-user',
      appointmentDate: DateTime.now().add(const Duration(days: 2)),
      timeSlot: '10:00 AM',
      status: AppointmentStatus.confirmed,
      type: AppointmentType.checkup,
      reason: 'Annual health checkup',
      consultationFee: 75.0,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      petName: 'Buddy',
      vetName: 'Dr. Sarah Johnson',
      vetClinic: 'Happy Paws Veterinary Clinic',
    ),
    Appointment(
      id: '2',
      petId: '2',
      vetId: '3',
      userId: 'demo-user',
      appointmentDate: DateTime.now().add(const Duration(days: 7)),
      timeSlot: '2:30 PM',
      status: AppointmentStatus.scheduled,
      type: AppointmentType.vaccination,
      reason: 'Rabies vaccination due',
      consultationFee: 120.0,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
      petName: 'Whiskers',
      vetName: 'Dr. Michael Chen',
      vetClinic: 'City Animal Hospital',
    ),
    Appointment(
      id: '3',
      petId: '1',
      vetId: '2',
      userId: 'demo-user',
      appointmentDate: DateTime.now().subtract(const Duration(days: 14)),
      timeSlot: '11:15 AM',
      status: AppointmentStatus.completed,
      type: AppointmentType.consultation,
      reason: 'Skin irritation concern',
      notes: 'Prescribed medicated shampoo. Follow up in 2 weeks.',
      consultationFee: 85.0,
      createdAt: DateTime.now().subtract(const Duration(days: 16)),
      updatedAt: DateTime.now().subtract(const Duration(days: 14)),
      petName: 'Buddy',
      vetName: 'Dr. Emily Rodriguez',
      vetClinic: 'Pet Care Plus',
    ),
    Appointment(
      id: '4',
      petId: '3',
      vetId: '4',
      userId: 'demo-user',
      appointmentDate: DateTime.now().add(const Duration(days: 1)),
      timeSlot: '9:00 AM',
      status: AppointmentStatus.confirmed,
      type: AppointmentType.emergency,
      reason: 'Limping after walk',
      consultationFee: 150.0,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 6)),
      petName: 'Max',
      vetName: 'Dr. James Wilson',
      vetClinic: 'Emergency Pet Hospital',
    ),
  ];

  static Future<List<Appointment>> getAppointments({
    AppointmentStatus? status,
    bool? upcoming,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var filtered = List<Appointment>.from(_appointments);
    
    if (status != null) {
      filtered = filtered.where((apt) => apt.status == status).toList();
    }
    
    if (upcoming != null) {
      if (upcoming) {
        filtered = filtered.where((apt) => apt.isUpcoming).toList();
      } else {
        filtered = filtered.where((apt) => apt.isPast).toList();
      }
    }
    
    // Sort by appointment date (upcoming first, then past)
    filtered.sort((a, b) {
      if (a.isUpcoming && b.isPast) return -1;
      if (a.isPast && b.isUpcoming) return 1;
      return a.appointmentDate.compareTo(b.appointmentDate);
    });
    
    return filtered;
  }

  static Future<Appointment> getAppointment(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final appointment = _appointments.firstWhere(
      (apt) => apt.id == id,
      orElse: () => throw Exception('Appointment not found'),
    );
    
    return appointment;
  }

  static Future<Appointment> createAppointment(CreateAppointmentRequest request) async {
    print('DEBUG: MockAppointmentService.createAppointment called');
    print('DEBUG: Request details:');
    print('  - petId: ${request.petId}');
    print('  - vetId: ${request.vetId}');
    print('  - date: ${request.appointmentDate}');
    print('  - timeSlot: ${request.timeSlot}');
    print('  - type: ${request.type}');
    
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newAppointment = Appointment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      petId: request.petId,
      vetId: request.vetId,
      userId: 'demo-user',
      appointmentDate: request.appointmentDate,
      timeSlot: request.timeSlot,
      status: AppointmentStatus.scheduled,
      type: request.type,
      reason: request.reason,
      notes: request.notes,
      consultationFee: _getConsultationFee(request.type),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      petName: _getPetName(request.petId),
      vetName: _getVetName(request.vetId),
      vetClinic: _getVetClinic(request.vetId),
    );
    
    print('DEBUG: Created appointment: ${newAppointment.id}');
    print('DEBUG: Appointment details: ${newAppointment.toJson()}');
    
    _appointments.add(newAppointment);
    print('DEBUG: Total appointments now: ${_appointments.length}');
    return newAppointment;
  }

  static Future<Appointment> updateAppointment(
    String appointmentId,
    UpdateAppointmentRequest request,
  ) async {
    print('DEBUG: MockAppointmentService.updateAppointment called');
    print('DEBUG: Appointment ID: $appointmentId');
    print('DEBUG: Update request: ${request.toJson()}');
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    final appointmentIndex = _appointments.indexWhere((apt) => apt.id == appointmentId);
    if (appointmentIndex == -1) {
      throw Exception('Appointment not found');
    }
    
    final existingAppointment = _appointments[appointmentIndex];
    final updatedAppointment = existingAppointment.copyWith(
      status: request.status ?? existingAppointment.status,
      appointmentDate: request.appointmentDate ?? existingAppointment.appointmentDate,
      timeSlot: request.timeSlot ?? existingAppointment.timeSlot,
      reason: request.reason ?? existingAppointment.reason,
      notes: request.notes ?? existingAppointment.notes,
      updatedAt: DateTime.now(),
    );
    
    _appointments[appointmentIndex] = updatedAppointment;
    
    print('DEBUG: Appointment updated successfully');
    print('DEBUG: New status: ${updatedAppointment.status}');
    
    return updatedAppointment;
  }



  static Future<void> cancelAppointment(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final index = _appointments.indexWhere((apt) => apt.id == id);
    if (index == -1) {
      throw Exception('Appointment not found');
    }
    
    final existing = _appointments[index];
    if (!existing.canBeCancelled) {
      throw Exception('This appointment cannot be cancelled');
    }
    
    _appointments[index] = existing.copyWith(
      status: AppointmentStatus.cancelled,
      updatedAt: DateTime.now(),
    );
  }

  static Future<List<AvailableTimeSlot>> getAvailableTimeSlots(
    String vetId,
    DateTime date,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    // Mock available time slots
    final timeSlots = [
      '9:00 AM', '9:30 AM', '10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM',
      '2:00 PM', '2:30 PM', '3:00 PM', '3:30 PM', '4:00 PM', '4:30 PM',
    ];
    
    // Simulate some slots being unavailable
    final unavailableSlots = ['10:00 AM', '2:30 PM', '4:00 PM'];
    
    return timeSlots.map((slot) {
      final isAvailable = !unavailableSlots.contains(slot);
      return AvailableTimeSlot(
        timeSlot: slot,
        isAvailable: isAvailable,
        reason: isAvailable ? null : 'Already booked',
      );
    }).toList();
  }

  static double _getConsultationFee(AppointmentType type) {
    switch (type) {
      case AppointmentType.checkup:
        return 75.0;
      case AppointmentType.vaccination:
        return 120.0;
      case AppointmentType.surgery:
        return 500.0;
      case AppointmentType.emergency:
        return 150.0;
      case AppointmentType.consultation:
        return 85.0;
      case AppointmentType.followUp:
        return 60.0;
    }
  }

  static String _getPetName(String petId) {
    switch (petId) {
      case '1':
        return 'Buddy';
      case '2':
        return 'Whiskers';
      case '3':
        return 'Max';
      default:
        return 'Unknown Pet';
    }
  }

  static String _getVetName(String vetId) {
    switch (vetId) {
      case '1':
        return 'Dr. Sarah Johnson';
      case '2':
        return 'Dr. Emily Rodriguez';
      case '3':
        return 'Dr. Michael Chen';
      case '4':
        return 'Dr. James Wilson';
      case '5':
        return 'Dr. Lisa Thompson';
      case '6':
        return 'Dr. Robert Davis';
      case '7':
        return 'Dr. Amanda White';
      case '8':
        return 'Dr. Kevin Brown';
      default:
        return 'Unknown Vet';
    }
  }

  static String _getVetClinic(String vetId) {
    switch (vetId) {
      case '1':
        return 'Happy Paws Veterinary Clinic';
      case '2':
        return 'Pet Care Plus';
      case '3':
        return 'City Animal Hospital';
      case '4':
        return 'Emergency Pet Hospital';
      case '5':
        return 'Westside Veterinary Services';
      case '6':
        return 'Animal Wellness Center';
      case '7':
        return 'Compassionate Care Animal Hospital';
      case '8':
        return 'Downtown Pet Clinic';
      default:
        return 'Unknown Clinic';
    }
  }
}
