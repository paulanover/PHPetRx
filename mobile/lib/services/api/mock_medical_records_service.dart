import '../../../models/medical_record.dart';

class MockMedicalRecordsService {
  static final List<MedicalRecord> _medicalRecords = [
    MedicalRecord(
      id: '1',
      petId: '1', // Buddy
      vetId: '1',
      appointmentId: '1',
      visitDate: DateTime.now().subtract(const Duration(days: 15)),
      diagnosis: 'Annual Wellness Check',
      treatment: 'Routine examination, vaccinations updated',
      notes: 'Buddy is in excellent health. Weight is stable. Recommended to continue current diet and exercise routine.',
      symptoms: ['None reported'],
      medications: [
        Medication(
          id: 'med_1',
          name: 'Heartgard Plus',
          dosage: '1 tablet',
          frequency: 'Monthly',
          duration: '12 months',
          instructions: 'Give with food on the same date each month',
          startDate: DateTime.now().subtract(const Duration(days: 15)),
          endDate: DateTime.now().add(const Duration(days: 350)),
          status: MedicationStatus.active,
        ),
      ],
      vaccinations: [
        Vaccination(
          id: 'vac_1',
          name: 'DHPP',
          vaccine: 'Distemper, Hepatitis, Parvovirus, Parainfluenza',
          administeredDate: DateTime.now().subtract(const Duration(days: 15)),
          nextDueDate: DateTime.now().add(const Duration(days: 350)),
          batchNumber: 'DHV2024-001',
          manufacturer: 'Zoetis',
          status: VaccinationStatus.current,
        ),
        Vaccination(
          id: 'vac_2',
          name: 'Rabies',
          vaccine: 'Rabies Vaccine',
          administeredDate: DateTime.now().subtract(const Duration(days: 15)),
          nextDueDate: DateTime.now().add(const Duration(days: 1095)), // 3 years
          batchNumber: 'RAB2024-005',
          manufacturer: 'Merck',
          status: VaccinationStatus.current,
        ),
      ],
      weight: 28.5,
      temperature: 101.2,
      bloodPressure: '120/80',
      heartRate: '90 bpm',
      attachments: [],
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    MedicalRecord(
      id: '2',
      petId: '1', // Buddy
      vetId: '2',
      visitDate: DateTime.now().subtract(const Duration(days: 95)),
      diagnosis: 'Ear Infection',
      treatment: 'Antibiotic ear drops prescribed',
      notes: 'Mild bacterial infection in left ear. Owner reported head shaking and scratching.',
      symptoms: ['Head shaking', 'Ear scratching', 'Mild discharge'],
      medications: [
        Medication(
          id: 'med_2',
          name: 'Otomax',
          dosage: '3-4 drops',
          frequency: 'Twice daily',
          duration: '10 days',
          instructions: 'Apply to affected ear after cleaning',
          startDate: DateTime.now().subtract(const Duration(days: 95)),
          endDate: DateTime.now().subtract(const Duration(days: 85)),
          status: MedicationStatus.completed,
        ),
      ],
      vaccinations: [],
      weight: 28.0,
      temperature: 101.8,
      attachments: [],
      createdAt: DateTime.now().subtract(const Duration(days: 95)),
      updatedAt: DateTime.now().subtract(const Duration(days: 85)),
    ),
    MedicalRecord(
      id: '3',
      petId: '2', // Luna
      vetId: '1',
      visitDate: DateTime.now().subtract(const Duration(days: 30)),
      diagnosis: 'Dental Cleaning',
      treatment: 'Professional dental cleaning under anesthesia',
      notes: 'Routine dental cleaning completed. Two minor tartar deposits removed. Teeth and gums in good condition.',
      symptoms: ['Mild tartar buildup'],
      medications: [
        Medication(
          id: 'med_3',
          name: 'Carprofen',
          dosage: '25mg',
          frequency: 'Twice daily',
          duration: '5 days',
          instructions: 'Give with food to prevent stomach upset',
          startDate: DateTime.now().subtract(const Duration(days: 30)),
          endDate: DateTime.now().subtract(const Duration(days: 25)),
          status: MedicationStatus.completed,
        ),
      ],
      vaccinations: [],
      weight: 4.2,
      temperature: 101.5,
      attachments: ['dental_xray_luna_2024.jpg'],
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    MedicalRecord(
      id: '4',
      petId: '3', // Max
      vetId: '3',
      visitDate: DateTime.now().subtract(const Duration(days: 7)),
      diagnosis: 'Skin Allergy',
      treatment: 'Antihistamine and topical treatment prescribed',
      notes: 'Seasonal allergies causing itching and redness. Recommended hypoallergenic diet trial.',
      symptoms: ['Itching', 'Red skin patches', 'Hair loss on belly'],
      medications: [
        Medication(
          id: 'med_4',
          name: 'Apoquel',
          dosage: '5.4mg',
          frequency: 'Twice daily',
          duration: '14 days',
          instructions: 'Can be given with or without food',
          startDate: DateTime.now().subtract(const Duration(days: 7)),
          endDate: DateTime.now().add(const Duration(days: 7)),
          status: MedicationStatus.active,
        ),
        Medication(
          id: 'med_5',
          name: 'Chlorhexidine Shampoo',
          dosage: 'As needed',
          frequency: 'Twice weekly',
          duration: '4 weeks',
          instructions: 'Lather and leave on for 5-10 minutes before rinsing',
          startDate: DateTime.now().subtract(const Duration(days: 7)),
          endDate: DateTime.now().add(const Duration(days: 21)),
          status: MedicationStatus.active,
        ),
      ],
      vaccinations: [],
      weight: 35.8,
      temperature: 101.0,
      attachments: ['skin_condition_photos.jpg'],
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  static Future<List<MedicalRecord>> getMedicalRecords({
    String? petId,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    var filtered = List<MedicalRecord>.from(_medicalRecords);
    
    if (petId != null) {
      filtered = filtered.where((record) => record.petId == petId).toList();
    }
    
    if (fromDate != null) {
      filtered = filtered.where((record) => 
          record.visitDate.isAfter(fromDate) || 
          record.visitDate.isAtSameMomentAs(fromDate)).toList();
    }
    
    if (toDate != null) {
      filtered = filtered.where((record) => 
          record.visitDate.isBefore(toDate) || 
          record.visitDate.isAtSameMomentAs(toDate)).toList();
    }
    
    // Sort by visit date (newest first)
    filtered.sort((a, b) => b.visitDate.compareTo(a.visitDate));
    
    print('DEBUG: MockMedicalRecordsService.getMedicalRecords');
    print('DEBUG: Filters - petId: $petId, fromDate: $fromDate, toDate: $toDate');
    print('DEBUG: Returning ${filtered.length} records');
    
    return filtered;
  }

  static Future<MedicalRecord> getMedicalRecord(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final record = _medicalRecords.firstWhere(
      (record) => record.id == id,
      orElse: () => throw Exception('Medical record not found'),
    );
    
    return record;
  }

  static Future<MedicalRecordSummary> getMedicalRecordSummary(String petId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final petRecords = _medicalRecords.where((record) => record.petId == petId).toList();
    
    if (petRecords.isEmpty) {
      return MedicalRecordSummary(
        petId: petId,
        totalRecords: 0,
        activeMedications: 0,
        upcomingVaccinations: 0,
        overdueVaccinations: 0,
        recentDiagnoses: [],
      );
    }
    
    // Sort by visit date
    petRecords.sort((a, b) => b.visitDate.compareTo(a.visitDate));
    
    // Count active medications
    int activeMedications = 0;
    for (final record in petRecords) {
      activeMedications += record.medications.where((med) => med.isActive).length;
    }
    
    // Count vaccination status
    int upcomingVaccinations = 0;
    int overdueVaccinations = 0;
    
    for (final record in petRecords) {
      for (final vaccination in record.vaccinations) {
        if (vaccination.isUpcoming) upcomingVaccinations++;
        if (vaccination.isOverdue) overdueVaccinations++;
      }
    }
    
    // Get recent diagnoses (last 6 months)
    final sixMonthsAgo = DateTime.now().subtract(const Duration(days: 180));
    final recentDiagnoses = petRecords
        .where((record) => record.visitDate.isAfter(sixMonthsAgo))
        .map((record) => record.diagnosis)
        .toSet()
        .toList();
    
    return MedicalRecordSummary(
      petId: petId,
      totalRecords: petRecords.length,
      lastVisit: petRecords.first.visitDate,
      activeMedications: activeMedications,
      upcomingVaccinations: upcomingVaccinations,
      overdueVaccinations: overdueVaccinations,
      recentDiagnoses: recentDiagnoses,
    );
  }

  static Future<List<Medication>> getActiveMedications(String petId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final petRecords = _medicalRecords.where((record) => record.petId == petId).toList();
    
    final activeMedications = <Medication>[];
    for (final record in petRecords) {
      activeMedications.addAll(record.medications.where((med) => med.isActive));
    }
    
    // Sort by start date (newest first)
    activeMedications.sort((a, b) => b.startDate.compareTo(a.startDate));
    
    return activeMedications;
  }

  static Future<List<Vaccination>> getVaccinationHistory(String petId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final petRecords = _medicalRecords.where((record) => record.petId == petId).toList();
    
    final vaccinations = <Vaccination>[];
    for (final record in petRecords) {
      vaccinations.addAll(record.vaccinations);
    }
    
    // Sort by administered date (newest first)
    vaccinations.sort((a, b) => b.administeredDate.compareTo(a.administeredDate));
    
    return vaccinations;
  }

  static Future<List<Vaccination>> getUpcomingVaccinations(String petId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final vaccinations = await getVaccinationHistory(petId);
    
    final upcoming = vaccinations.where((vac) => 
        vac.nextDueDate != null && 
        vac.nextDueDate!.isAfter(DateTime.now()) &&
        vac.daysUntilDue <= 60 // Next 60 days
    ).toList();
    
    // Sort by due date (soonest first)
    upcoming.sort((a, b) => a.nextDueDate!.compareTo(b.nextDueDate!));
    
    return upcoming;
  }

  static Future<MedicalRecord> createMedicalRecord(CreateMedicalRecordRequest request) async {
    print('DEBUG: MockMedicalRecordsService.createMedicalRecord called');
    print('DEBUG: Request for pet: ${request.petId}');
    
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Convert request medications to Medication objects
    final medications = request.medications.map((medReq) => Medication(
      id: 'med_${DateTime.now().millisecondsSinceEpoch}',
      name: medReq.name,
      dosage: medReq.dosage,
      frequency: medReq.frequency,
      duration: medReq.duration,
      instructions: medReq.instructions,
      startDate: medReq.startDate,
      endDate: medReq.endDate,
      status: MedicationStatus.active,
    )).toList();
    
    // Convert request vaccinations to Vaccination objects
    final vaccinations = request.vaccinations.map((vacReq) => Vaccination(
      id: 'vac_${DateTime.now().millisecondsSinceEpoch}',
      name: vacReq.name,
      vaccine: vacReq.vaccine,
      administeredDate: vacReq.administeredDate,
      nextDueDate: vacReq.nextDueDate,
      batchNumber: vacReq.batchNumber,
      manufacturer: vacReq.manufacturer,
      notes: vacReq.notes,
      status: VaccinationStatus.current,
    )).toList();
    
    final newRecord = MedicalRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      petId: request.petId,
      vetId: request.vetId,
      appointmentId: request.appointmentId,
      visitDate: request.visitDate,
      diagnosis: request.diagnosis,
      treatment: request.treatment,
      notes: request.notes,
      symptoms: request.symptoms,
      medications: medications,
      vaccinations: vaccinations,
      weight: request.vitals?.weight,
      temperature: request.vitals?.temperature,
      bloodPressure: request.vitals?.bloodPressure,
      heartRate: request.vitals?.heartRate,
      attachments: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    _medicalRecords.add(newRecord);
    
    print('DEBUG: Medical record created: ${newRecord.id}');
    print('DEBUG: Total records now: ${_medicalRecords.length}');
    
    return newRecord;
  }

  static Future<void> deleteMedicalRecord(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    _medicalRecords.removeWhere((record) => record.id == id);
  }

  // Helper method to generate sample data for a specific pet
  static Future<void> generateSampleRecordsForPet(String petId) async {
    // This could be used to generate additional sample data if needed
    print('DEBUG: Generating sample records for pet: $petId');
  }
}
