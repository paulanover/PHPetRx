import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/medical_record.dart';
import '../../models/pet.dart';
import '../../providers/medical_records_provider.dart';
import '../../providers/pet_provider.dart';

class MedicalRecordsScreen extends ConsumerStatefulWidget {
  final String? petId;

  const MedicalRecordsScreen({
    super.key,
    this.petId,
  });

  @override
  ConsumerState<MedicalRecordsScreen> createState() => _MedicalRecordsScreenState();
}

class _MedicalRecordsScreenState extends ConsumerState<MedicalRecordsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? _selectedPetId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _selectedPetId = widget.petId;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final petState = ref.watch(petProvider);
    final pets = petState.pets;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Records'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        bottom: _selectedPetId != null
            ? TabBar(
                controller: _tabController,
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: const [
                  Tab(text: 'Records'),
                  Tab(text: 'Medications'),
                  Tab(text: 'Vaccines'),
                  Tab(text: 'Summary'),
                ],
              )
            : null,
      ),
      body: Column(
        children: [
          // Pet Selector
          if (_selectedPetId == null)
            Container(
              padding: const EdgeInsets.all(16),
              child: petState.status == PetStatus.loading
                  ? const Center(child: CircularProgressIndicator())
                  : petState.status == PetStatus.error
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.error, size: 48, color: Colors.red),
                              const SizedBox(height: 16),
                              Text('Error: ${petState.error}'),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () => ref.read(petProvider.notifier).loadPets(),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        )
                      : pets.isEmpty
                          ? const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.pets, size: 48, color: Colors.grey),
                                  SizedBox(height: 16),
                                  Text('No pets found'),
                                ],
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Select a pet to view medical records:',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ...pets.map((pet) => _PetSelectionCard(
                                      pet: pet,
                                      onTap: () {
                                        setState(() {
                                          _selectedPetId = pet.id;
                                        });
                                      },
                                    )),
                              ],
                            ),
            ),

          // Pet Selector Dropdown (when pet is selected)
          if (_selectedPetId != null)
            Container(
              padding: const EdgeInsets.all(16),
              child: Builder(
                builder: (context) {
                  final selectedPet = pets.firstWhere(
                    (pet) => pet.id == _selectedPetId!,
                    orElse: () => pets.first,
                  );
                  
                  return Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: selectedPet.profilePicture != null
                            ? NetworkImage(selectedPet.profilePicture!)
                            : null,
                        child: selectedPet.profilePicture == null
                            ? Text(selectedPet.name[0].toUpperCase())
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedPetId,
                          decoration: const InputDecoration(
                            labelText: 'Select Pet',
                            border: OutlineInputBorder(),
                          ),
                          items: pets.map((pet) {
                            return DropdownMenuItem(
                              value: pet.id,
                              child: Text(pet.name),
                            );
                          }).toList(),
                          onChanged: (petId) {
                            if (petId != null) {
                              setState(() => _selectedPetId = petId);
                            }
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

          // Tab Content
          if (_selectedPetId != null)
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _MedicalRecordsTab(petId: _selectedPetId!),
                  _MedicationsTab(petId: _selectedPetId!),
                  _VaccinationsTab(petId: _selectedPetId!),
                  _SummaryTab(petId: _selectedPetId!),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _PetSelectionCard extends StatelessWidget {
  final Pet pet;
  final VoidCallback onTap;

  const _PetSelectionCard({
    required this.pet,
    required this.onTap,
  });

  int _calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month || 
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: pet.profilePicture != null
              ? NetworkImage(pet.profilePicture!)
              : null,
          child: pet.profilePicture == null
              ? Text(pet.name[0].toUpperCase())
              : null,
        ),
        title: Text(pet.name),
        subtitle: Text('${pet.breed} • ${_calculateAge(pet.dateOfBirth)} years old'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}

class _MedicalRecordsTab extends ConsumerWidget {
  final String petId;

  const _MedicalRecordsTab({required this.petId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync = ref.watch(petMedicalRecordsProvider(petId));

    return RefreshIndicator(
      onRefresh: () async {
        ref.refresh(petMedicalRecordsProvider(petId));
      },
      child: recordsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error loading records: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(petMedicalRecordsProvider(petId)),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (records) {
          if (records.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.medical_information, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No medical records found'),
                  SizedBox(height: 8),
                  Text(
                    'Medical records will appear here after vet visits',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];
              return _MedicalRecordCard(record: record);
            },
          );
        },
      ),
    );
  }
}

class _MedicalRecordCard extends StatelessWidget {
  final MedicalRecord record;

  const _MedicalRecordCard({required this.record});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF2E7D32),
          child: const Icon(Icons.medical_services, color: Colors.white),
        ),
        title: Text(
          record.diagnosis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(DateFormat('MMM dd, yyyy').format(record.visitDate)),
            const SizedBox(height: 4),
            Text(
              record.treatment,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (record.symptoms.isNotEmpty) ...[
                  _SectionHeader('Symptoms'),
                  ...record.symptoms.map((symptom) => _BulletPoint(symptom)),
                  const SizedBox(height: 16),
                ],
                
                _SectionHeader('Treatment'),
                Text(record.treatment),
                
                if (record.notes != null) ...[
                  const SizedBox(height: 16),
                  _SectionHeader('Notes'),
                  Text(record.notes!),
                ],
                
                if (record.hasVitals) ...[
                  const SizedBox(height: 16),
                  _SectionHeader('Vital Signs'),
                  _VitalSignsRow(record),
                ],
                
                if (record.hasMedications) ...[
                  const SizedBox(height: 16),
                  _SectionHeader('Medications Prescribed'),
                  ...record.medications.map((med) => _MedicationTile(med)),
                ],
                
                if (record.hasVaccinations) ...[
                  const SizedBox(height: 16),
                  _SectionHeader('Vaccinations Given'),
                  ...record.vaccinations.map((vac) => _VaccinationTile(vac)),
                ],
                
                if (record.hasAttachments) ...[
                  const SizedBox(height: 16),
                  _SectionHeader('Attachments'),
                  ...record.attachments.map((attachment) => 
                      _AttachmentTile(attachment)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicationsTab extends ConsumerWidget {
  final String petId;

  const _MedicationsTab({required this.petId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medicationsAsync = ref.watch(activeMedicationsProvider(petId));

    return medicationsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (medications) {
        if (medications.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.medication, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('No active medications'),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: medications.length,
          itemBuilder: (context, index) {
            final medication = medications[index];
            return _MedicationCard(medication: medication);
          },
        );
      },
    );
  }
}

class _VaccinationsTab extends ConsumerWidget {
  final String petId;

  const _VaccinationsTab({required this.petId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vaccinationsAsync = ref.watch(vaccinationHistoryProvider(petId));

    return vaccinationsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (vaccinations) {
        if (vaccinations.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.vaccines, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('No vaccination records'),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: vaccinations.length,
          itemBuilder: (context, index) {
            final vaccination = vaccinations[index];
            return _VaccinationCard(vaccination: vaccination);
          },
        );
      },
    );
  }
}

class _SummaryTab extends ConsumerWidget {
  final String petId;

  const _SummaryTab({required this.petId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(medicalRecordSummaryProvider(petId));
    final upcomingVaccinationsAsync = ref.watch(upcomingVaccinationsProvider(petId));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        summaryAsync.when(
          loading: () => const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
          error: (error, stack) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error loading summary: $error'),
            ),
          ),
          data: (summary) => _SummaryCard(summary: summary),
        ),
        
        const SizedBox(height: 16),
        
        upcomingVaccinationsAsync.when(
          loading: () => const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
          error: (error, stack) => const SizedBox(),
          data: (upcoming) => upcoming.isNotEmpty
              ? _UpcomingVaccinationsCard(vaccinations: upcoming)
              : const SizedBox(),
        ),
      ],
    );
  }
}

// Helper Widgets
class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: const Color(0xFF2E7D32),
        ),
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;

  const _BulletPoint(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _VitalSignsRow extends StatelessWidget {
  final MedicalRecord record;

  const _VitalSignsRow(this.record);

  @override
  Widget build(BuildContext context) {
    final vitals = <String>[];
    
    if (record.weight != null) vitals.add('Weight: ${record.weight}kg');
    if (record.temperature != null) vitals.add('Temp: ${record.temperature}°F');
    if (record.bloodPressure != null) vitals.add('BP: ${record.bloodPressure}');
    if (record.heartRate != null) vitals.add('HR: ${record.heartRate}');
    
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: vitals.map((vital) => Chip(
        label: Text(vital, style: const TextStyle(fontSize: 12)),
        backgroundColor: Colors.blue.shade50,
      )).toList(),
    );
  }
}

class _MedicationTile extends StatelessWidget {
  final Medication medication;

  const _MedicationTile(this.medication);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                medication.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: medication.isActive ? Colors.green.shade100 : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  medication.statusDisplayName,
                  style: TextStyle(
                    fontSize: 10,
                    color: medication.isActive ? Colors.green.shade700 : Colors.grey.shade700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('${medication.dosage} • ${medication.frequency}'),
          if (medication.instructions != null)
            Text(
              medication.instructions!,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
        ],
      ),
    );
  }
}

class _VaccinationTile extends StatelessWidget {
  final Vaccination vaccination;

  const _VaccinationTile(this.vaccination);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vaccination.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(vaccination.vaccine),
          Text(
            'Given: ${DateFormat('MMM dd, yyyy').format(vaccination.administeredDate)}',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          if (vaccination.nextDueDate != null)
            Text(
              'Next due: ${DateFormat('MMM dd, yyyy').format(vaccination.nextDueDate!)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
        ],
      ),
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  final String attachment;

  const _AttachmentTile(this.attachment);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.attachment),
      title: Text(attachment),
      trailing: const Icon(Icons.download),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Download feature coming soon!')),
        );
      },
    );
  }
}

class _MedicationCard extends StatelessWidget {
  final Medication medication;

  const _MedicationCard({required this.medication});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  medication.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: medication.isActive ? Colors.green.shade100 : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    medication.statusDisplayName,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: medication.isActive ? Colors.green.shade700 : Colors.grey.shade700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Dosage: ${medication.dosage}'),
            Text('Frequency: ${medication.frequency}'),
            Text('Duration: ${medication.duration}'),
            if (medication.instructions != null) ...[
              const SizedBox(height: 8),
              Text(
                'Instructions: ${medication.instructions}',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Started: ${DateFormat('MMM dd, yyyy').format(medication.startDate)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            if (medication.endDate != null)
              Text(
                'Ends: ${DateFormat('MMM dd, yyyy').format(medication.endDate!)}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}

class _VaccinationCard extends StatelessWidget {
  final Vaccination vaccination;

  const _VaccinationCard({required this.vaccination});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  vaccination.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: vaccination.isCurrent 
                        ? Colors.green.shade100 
                        : vaccination.isOverdue 
                            ? Colors.red.shade100 
                            : Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    vaccination.statusDisplayName,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: vaccination.isCurrent 
                          ? Colors.green.shade700 
                          : vaccination.isOverdue 
                              ? Colors.red.shade700 
                              : Colors.orange.shade700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Vaccine: ${vaccination.vaccine}'),
            Text('Given: ${DateFormat('MMM dd, yyyy').format(vaccination.administeredDate)}'),
            if (vaccination.nextDueDate != null)
              Text('Next due: ${DateFormat('MMM dd, yyyy').format(vaccination.nextDueDate!)}'),
            if (vaccination.manufacturer != null)
              Text('Manufacturer: ${vaccination.manufacturer}'),
            if (vaccination.batchNumber != null)
              Text('Batch: ${vaccination.batchNumber}'),
            if (vaccination.notes != null) ...[
              const SizedBox(height: 8),
              Text(
                'Notes: ${vaccination.notes}',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final MedicalRecordSummary summary;

  const _SummaryCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Health Summary',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _SummaryItem(
                  icon: Icons.medical_information,
                  label: 'Total Records',
                  value: summary.totalRecords.toString(),
                  color: Colors.blue,
                ),
                _SummaryItem(
                  icon: Icons.medication,
                  label: 'Active Meds',
                  value: summary.activeMedications.toString(),
                  color: Colors.green,
                ),
                _SummaryItem(
                  icon: Icons.vaccines,
                  label: 'Upcoming',
                  value: summary.upcomingVaccinations.toString(),
                  color: Colors.orange,
                ),
                _SummaryItem(
                  icon: Icons.warning,
                  label: 'Overdue',
                  value: summary.overdueVaccinations.toString(),
                  color: Colors.red,
                ),
              ],
            ),
            if (summary.lastVisit != null) ...[
              const SizedBox(height: 16),
              Text(
                'Last Visit: ${DateFormat('MMM dd, yyyy').format(summary.lastVisit!)}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
            if (summary.recentDiagnoses.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'Recent Diagnoses:',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              ...summary.recentDiagnoses.map((diagnosis) => 
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Text('• '),
                        Text(diagnosis),
                      ],
                    ),
                  ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class _UpcomingVaccinationsCard extends StatelessWidget {
  final List<Vaccination> vaccinations;

  const _UpcomingVaccinationsCard({required this.vaccinations});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.schedule, color: Colors.orange.shade700),
                const SizedBox(width: 8),
                Text(
                  'Upcoming Vaccinations',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...vaccinations.map((vaccination) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(vaccination.name),
                  Text(
                    '${vaccination.daysUntilDue} days',
                    style: TextStyle(
                      color: vaccination.daysUntilDue <= 7 
                          ? Colors.red 
                          : Colors.orange.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
