import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../models/appointment.dart';
import '../../models/pet.dart';
import '../../models/vet.dart';
import '../../providers/appointment_provider.dart';
import '../../providers/pet_provider.dart';

class BookAppointmentScreen extends ConsumerStatefulWidget {
  final String vetId;
  final String? petId;

  const BookAppointmentScreen({
    super.key,
    required this.vetId,
    this.petId,
  });

  @override
  ConsumerState<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends ConsumerState<BookAppointmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  final _notesController = TextEditingController();
  
  String? _selectedPetId;
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  AppointmentType _selectedType = AppointmentType.checkup;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedPetId = widget.petId;
  }

  @override
  void dispose() {
    _reasonController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pets = ref.watch(petsListProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: pets.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.pets, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('No pets found'),
                  const SizedBox(height: 8),
                  const Text('Add a pet first to book an appointment'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => ref.read(petProvider.notifier).loadPets(),
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            )
          : _buildForm(pets),
    );
  }

  Widget _buildForm(List<Pet> pets) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Pet Selection
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Pet',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _selectedPetId,
                    decoration: const InputDecoration(
                      labelText: 'Pet',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a pet';
                      }
                      return null;
                    },
                    items: pets.map((pet) {
                      return DropdownMenuItem(
                        value: pet.id,
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: pet.type == PetType.dog 
                                  ? Colors.brown.shade200 
                                  : Colors.orange.shade200,
                              child: Icon(
                                pet.type == PetType.dog ? Icons.pets : Icons.pets,
                                size: 16,
                                color: pet.type == PetType.dog 
                                    ? Colors.brown.shade700 
                                    : Colors.orange.shade700,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    pet.name ?? 'Unknown Pet',
                                    style: const TextStyle(fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    '${pet.breed ?? 'Unknown breed'} • ${pet.ageString}',
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedPetId = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Appointment Type
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appointment Type',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<AppointmentType>(
                    value: _selectedType,
                    decoration: const InputDecoration(
                      labelText: 'Type',
                      border: OutlineInputBorder(),
                    ),
                    items: AppointmentType.values.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(_getAppointmentTypeDisplayName(type)),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedType = value;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Date Selection
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Date',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _selectDate,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today),
                          const SizedBox(width: 12),
                          Text(
                            _selectedDate != null
                                ? DateFormat('EEEE, MMMM d, y').format(_selectedDate!)
                                : 'Select appointment date',
                            style: TextStyle(
                              color: _selectedDate != null ? null : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Time Slot Selection
          if (_selectedDate != null) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available Time Slots',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTimeSlots(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          
          // Reason
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reason for Visit',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _reasonController,
                    decoration: const InputDecoration(
                      labelText: 'Reason (optional)',
                      hintText: 'Brief description of the visit purpose',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Notes
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Additional Notes',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _notesController,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      hintText: 'Any additional information for the vet',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Book Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _canBookAppointment() ? _bookAppointment : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text(
                      'Book Appointment',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
            ),
          ),
          
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildTimeSlots() {
    if (_selectedDate == null) return const SizedBox.shrink();
    
    final timeSlotsAsync = ref.watch(availableTimeSlotsProvider(
      TimeSlotRequest(vetId: widget.vetId, date: _selectedDate!),
    ));
    
    return timeSlotsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Text('Error loading time slots: $error'),
      data: (timeSlots) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: timeSlots.map((slot) {
            final isSelected = _selectedTimeSlot == slot.timeSlot;
            return FilterChip(
              label: Text(slot.timeSlot),
              selected: isSelected,
              onSelected: slot.isAvailable ? (selected) {
                setState(() {
                  _selectedTimeSlot = selected ? slot.timeSlot : null;
                });
              } : null,
              backgroundColor: slot.isAvailable ? null : Colors.grey.shade200,
              selectedColor: const Color(0xFF2E7D32).withOpacity(0.2),
              checkmarkColor: const Color(0xFF2E7D32),
              disabledColor: Colors.grey.shade200,
              labelStyle: TextStyle(
                color: slot.isAvailable 
                    ? (isSelected ? const Color(0xFF2E7D32) : null)
                    : Colors.grey.shade500,
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final firstDate = now;
    final lastDate = now.add(const Duration(days: 90));
    
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now.add(const Duration(days: 1)),
      firstDate: firstDate,
      lastDate: lastDate,
      selectableDayPredicate: (date) {
        // Don't allow booking on Sundays (example business rule)
        return date.weekday != DateTime.sunday;
      },
    );
    
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _selectedTimeSlot = null; // Reset time slot when date changes
      });
    }
  }

  bool _canBookAppointment() {
    return _selectedPetId != null &&
           _selectedDate != null &&
           _selectedTimeSlot != null &&
           _selectedType != null;
  }

  double _getConsultationFee(AppointmentType type) {
    switch (type) {
      case AppointmentType.checkup:
        return 75.0;
      case AppointmentType.vaccination:
        return 85.0;
      case AppointmentType.surgery:
        return 250.0;
      case AppointmentType.emergency:
        return 150.0;
      case AppointmentType.consultation:
        return 100.0;
      case AppointmentType.followUp:
        return 50.0;
    }
  }

  Future<void> _bookAppointment() async {
    print('DEBUG: Starting appointment booking...');
    print('DEBUG: Form valid: ${_formKey.currentState?.validate()}');
    print('DEBUG: Can book: ${_canBookAppointment()}');
    print('DEBUG: Selected pet: $_selectedPetId');
    print('DEBUG: Selected date: $_selectedDate');
    print('DEBUG: Selected time: $_selectedTimeSlot');
    
    if (!_formKey.currentState!.validate() || !_canBookAppointment()) {
      print('DEBUG: Validation failed or cannot book');
      return;
    }
    
    setState(() {
      _isLoading = true;
    });
    
    try {
      final request = CreateAppointmentRequest(
        petId: _selectedPetId!,
        vetId: widget.vetId,
        appointmentDate: _selectedDate!,
        timeSlot: _selectedTimeSlot!,
        type: _selectedType,
        reason: _reasonController.text.trim().isEmpty ? null : _reasonController.text.trim(),
        notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
      );
      
      print('DEBUG: Created request: ${request.toJson()}');
      
      final newAppointment = await ref.read(appointmentsProvider.notifier).createAppointment(request);
      
      if (mounted) {
        // Navigate to payment screen
        final consultationFee = _getConsultationFee(_selectedType);
        context.push('/payment/${newAppointment.id}?amount=$consultationFee');
      }
    } catch (error, stackTrace) {
      print('DEBUG: Error booking appointment: $error');
      print('DEBUG: Stack trace: $stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to book appointment: $error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _getAppointmentTypeDisplayName(AppointmentType type) {
    switch (type) {
      case AppointmentType.checkup:
        return 'General Checkup';
      case AppointmentType.vaccination:
        return 'Vaccination';
      case AppointmentType.surgery:
        return 'Surgery';
      case AppointmentType.emergency:
        return 'Emergency';
      case AppointmentType.consultation:
        return 'Consultation';
      case AppointmentType.followUp:
        return 'Follow-up';
    }
  }
}
