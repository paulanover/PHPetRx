import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/notification_provider.dart';
import '../../providers/theme_provider.dart';
import 'package:intl/intl.dart';
import '../../providers/pet_provider.dart';
import '../../providers/vet_provider.dart';
import '../../providers/appointment_provider.dart';
import '../../models/pet.dart';
import '../../models/vet.dart';
import '../../models/appointment.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardTab(),
    const PetsTab(),
    const VetsTab(),
    const AppointmentsTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: 'My Pets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital),
            label: 'Vets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class DashboardTab extends ConsumerWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          // Settings button
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
          ),
          // Theme toggle button
          Consumer(
            builder: (context, ref, child) {
              final themeNotifier = ref.read(themeModeProvider.notifier);
              return IconButton(
                icon: Icon(themeNotifier.currentThemeIcon),
                tooltip: 'Switch to ${themeNotifier.currentThemeName} Mode',
                onPressed: () {
                  themeNotifier.toggleTheme();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Switched to ${themeNotifier.currentThemeName} Mode'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          ),
          // Notifications button
          Consumer(
            builder: (context, ref, child) {
              final unreadCountAsync = ref.watch(unreadNotificationsCountProvider);
              return unreadCountAsync.when(
                data: (count) => Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications),
                      onPressed: () => context.push('/notifications'),
                    ),
                    if (count > 0)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            count > 99 ? '99+' : count.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                loading: () => IconButton(
                  icon: const Icon(Icons.notifications),
                  onPressed: () => context.push('/notifications'),
                ),
                error: (_, __) => IconButton(
                  icon: const Icon(Icons.notifications),
                  onPressed: () => context.push('/notifications'),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to PetPal Connect!',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2E7D32),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your one-stop platform for pet care and veterinary services.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Quick Actions
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _QuickActionCard(
                    icon: Icons.pets,
                    title: 'Add Pet',
                    subtitle: 'Register a new pet',
                    color: Colors.blue,
                    onTap: () => context.push('/add-pet'),
                  ),
                  _QuickActionCard(
                    icon: Icons.medical_information,
                    title: 'Medical Records',
                    subtitle: 'View health history',
                    color: Colors.purple,
                    onTap: () => context.push('/medical-records'),
                  ),
                  _QuickActionCard(
                    icon: Icons.chat,
                    title: 'Chat with Vet',
                    subtitle: 'Message your veterinarian',
                    color: Colors.teal,
                    onTap: () => context.push('/chat'),
                  ),
                  _QuickActionCard(
                    icon: Icons.notifications,
                    title: 'Notifications',
                    subtitle: 'View alerts & reminders',
                    color: Colors.orange,
                    onTap: () => context.push('/notifications'),
                  ),
                  _QuickActionCard(
                    icon: Icons.search,
                    title: 'Find Vets',
                    subtitle: 'Search nearby vets',
                    color: Colors.green,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Find Vets feature coming soon!')),
                      );
                    },
                  ),
                  _QuickActionCard(
                    icon: Icons.calendar_today,
                    title: 'Book Appointment',
                    subtitle: 'Schedule a visit',
                    color: Colors.orange,
                    onTap: () {
                      // Navigate to booking screen with first vet for testing
                      context.push('/book-appointment/1');
                    },
                  ),
                  _QuickActionCard(
                    icon: Icons.medical_services,
                    title: 'Medical Records',
                    subtitle: 'View pet health',
                    color: Colors.purple,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Medical Records feature coming soon!')),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            // Test Booking Button
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _testBooking(context, ref),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: const Text('TEST BOOKING (Debug)'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _testBooking(BuildContext context, WidgetRef ref) async {
    print('DEBUG: Test booking button pressed');
    
    try {
      final request = CreateAppointmentRequest(
        petId: '1', // Test with first pet
        vetId: '1', // Test with first vet
        appointmentDate: DateTime.now().add(const Duration(days: 1)),
        timeSlot: '10:00 AM',
        type: AppointmentType.checkup,
        reason: 'Test booking from dashboard',
        notes: 'This is a test booking',
      );
      
      print('DEBUG: About to call createAppointment');
      await ref.read(appointmentsProvider.notifier).createAppointment(request);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Test appointment booked successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (error, stackTrace) {
      print('DEBUG: Test booking failed: $error');
      print('DEBUG: Stack trace: $stackTrace');
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Test booking failed: $error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Placeholder tabs
class PetsTab extends ConsumerStatefulWidget {
  const PetsTab({super.key});

  @override
  ConsumerState<PetsTab> createState() => _PetsTabState();
}

class _PetsTabState extends ConsumerState<PetsTab> {
  @override
  void initState() {
    super.initState();
    // Load pets when the tab is first opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(petProvider.notifier).loadPets();
    });
  }

  @override
  Widget build(BuildContext context) {
    final petState = ref.watch(petProvider);
    final pets = petState.pets;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Pets'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              context.push('/add-pet');
            },
          ),
        ],
      ),
      body: _buildBody(petState, pets),
    );
  }

  Widget _buildBody(PetState petState, List<Pet> pets) {
    if (petState.status == PetStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (petState.status == PetStatus.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Error loading pets',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              petState.error ?? 'Unknown error occurred',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(petProvider.notifier).loadPets();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (pets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.pets,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No pets yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Add your first pet to get started!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                context.push('/add-pet');
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Pet'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(petProvider.notifier).loadPets();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pets.length,
        itemBuilder: (context, index) {
          final pet = pets[index];
          return _PetCard(pet: pet);
        },
      ),
    );
  }
}

class _PetCard extends StatelessWidget {
  final Pet pet;

  const _PetCard({required this.pet});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          _showPetDetails(context, pet);
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Pet Avatar
              CircleAvatar(
                radius: 30,
                backgroundColor: _getPetTypeColor(pet.type),
                child: Icon(
                  _getPetTypeIcon(pet.type),
                  size: 30,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              
              // Pet Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pet.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${pet.breed} • ${pet.ageString}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    if (pet.weight != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '${pet.weight}kg',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              
              // Gender Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: pet.gender == PetGender.male 
                      ? Colors.blue.withOpacity(0.1)
                      : Colors.pink.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  pet.gender.name.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: pet.gender == PetGender.male 
                        ? Colors.blue[700]
                        : Colors.pink[700],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getPetTypeColor(PetType type) {
    switch (type) {
      case PetType.dog:
        return Colors.brown;
      case PetType.cat:
        return Colors.orange;
      case PetType.bird:
        return Colors.blue;
      case PetType.rabbit:
        return Colors.grey;
      case PetType.fish:
        return Colors.cyan;
      case PetType.reptile:
        return Colors.green;
      case PetType.other:
        return Colors.purple;
    }
  }

  IconData _getPetTypeIcon(PetType type) {
    switch (type) {
      case PetType.dog:
        return Icons.pets;
      case PetType.cat:
        return Icons.pets;
      case PetType.bird:
        return Icons.flutter_dash;
      case PetType.rabbit:
        return Icons.cruelty_free;
      case PetType.fish:
        return Icons.set_meal;
      case PetType.reptile:
        return Icons.bug_report;
      case PetType.other:
        return Icons.pets;
    }
  }

  void _showPetDetails(BuildContext context, Pet pet) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(pet.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow('Type', pet.type.name.toUpperCase()),
            _DetailRow('Breed', pet.breed),
            _DetailRow('Gender', pet.gender.name.toUpperCase()),
            _DetailRow('Age', pet.ageString),
            if (pet.weight != null) _DetailRow('Weight', '${pet.weight}kg'),
            if (pet.color != null) _DetailRow('Color', pet.color!),
            if (pet.microchipId != null) _DetailRow('Microchip', pet.microchipId!),
            if (pet.notes != null && pet.notes!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Notes:',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(pet.notes!),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class VetsTab extends ConsumerStatefulWidget {
  const VetsTab({super.key});

  @override
  ConsumerState<VetsTab> createState() => _VetsTabState();
}

class _VetsTabState extends ConsumerState<VetsTab> {
  final _searchController = TextEditingController();
  bool _showFilters = false;
  VetSpecialty? _selectedSpecialty;
  double? _maxFee;
  double _minRating = 0.0;
  bool _availableOnly = false;

  @override
  void initState() {
    super.initState();
    // Load vets when the tab is first opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(vetProvider.notifier).loadAllVets();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    final request = VetSearchRequest(
      location: _searchController.text.isNotEmpty ? _searchController.text : null,
      specialties: _selectedSpecialty != null ? [_selectedSpecialty!] : null,
      maxFee: _maxFee,
      minRating: _minRating > 0 ? _minRating : null,
      availableOnly: _availableOnly,
    );

    ref.read(vetProvider.notifier).searchVets(request);
  }

  void _clearSearch() {
    _searchController.clear();
    _selectedSpecialty = null;
    _maxFee = null;
    _minRating = 0.0;
    _availableOnly = false;
    setState(() {
      _showFilters = false;
    });
    ref.read(vetProvider.notifier).clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    final vetState = ref.watch(vetProvider);
    final vets = vetState.vets;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Veterinarians'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(_showFilters ? Icons.filter_list_off : Icons.filter_list),
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search by location or name...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: _clearSearch,
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSubmitted: (_) => _performSearch(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _performSearch,
                  child: const Text('Search'),
                ),
              ],
            ),
          ),

          // Filters
          if (_showFilters) _buildFilters(),

          // Results
          Expanded(
            child: _buildBody(vetState, vets),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Specialty Filter
          DropdownButtonFormField<VetSpecialty>(
            value: _selectedSpecialty,
            decoration: const InputDecoration(
              labelText: 'Specialty',
              isDense: true,
            ),
            items: [
              const DropdownMenuItem<VetSpecialty>(
                value: null,
                child: Text('All Specialties'),
              ),
              ...VetSpecialty.values.map((specialty) {
                return DropdownMenuItem(
                  value: specialty,
                  child: Text(specialty.name.toUpperCase()),
                );
              }),
            ],
            onChanged: (value) {
              setState(() {
                _selectedSpecialty = value;
              });
            },
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              // Max Fee Filter
              Expanded(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Max Fee (\$)',
                    isDense: true,
                  ),
                  onChanged: (value) {
                    _maxFee = double.tryParse(value);
                  },
                ),
              ),
              const SizedBox(width: 16),

              // Available Only Switch
              Expanded(
                child: SwitchListTile(
                  title: const Text('Available Only', style: TextStyle(fontSize: 14)),
                  value: _availableOnly,
                  onChanged: (value) {
                    setState(() {
                      _availableOnly = value;
                    });
                  },
                  dense: true,
                ),
              ),
            ],
          ),

          // Min Rating Slider
          Text('Minimum Rating: ${_minRating.toStringAsFixed(1)}'),
          Slider(
            value: _minRating,
            min: 0.0,
            max: 5.0,
            divisions: 10,
            onChanged: (value) {
              setState(() {
                _minRating = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBody(VetState vetState, List<Vet> vets) {
    if (vetState.status == VetStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (vetState.status == VetStatus.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Error loading veterinarians',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              vetState.error ?? 'Unknown error occurred',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(vetProvider.notifier).refreshVets();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (vets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_hospital,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No veterinarians found',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search criteria',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _clearSearch,
              child: const Text('Clear Filters'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(vetProvider.notifier).refreshVets();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: vets.length,
        itemBuilder: (context, index) {
          final vet = vets[index];
          return _VetCard(vet: vet);
        },
      ),
    );
  }
}

class _VetCard extends StatelessWidget {
  final Vet vet;

  const _VetCard({required this.vet});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          _showVetDetails(context, vet);
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Vet Avatar
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: const Color(0xFF1976D2),
                    child: Text(
                      '${vet.firstName[0]}${vet.lastName[0]}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Vet Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vet.fullName,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          vet.clinicName,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          vet.experienceString,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Availability Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: vet.isAvailable 
                          ? Colors.green.withOpacity(0.1)
                          : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      vet.isAvailable ? 'AVAILABLE' : 'BUSY',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: vet.isAvailable 
                            ? Colors.green[700]
                            : Colors.red[700],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // Specialties
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: vet.specialties.map((specialty) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      specialty.name.toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color(0xFF2E7D32),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              
              // Rating and Fee
              Row(
                children: [
                  Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${vet.rating} (${vet.reviewCount} reviews)',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const Spacer(),
                  Text(
                    '\$${vet.consultationFee.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showVetDetails(BuildContext context, Vet vet) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(vet.fullName),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _VetDetailRow('Clinic', vet.clinicName),
              _VetDetailRow('Address', vet.clinicAddress),
              _VetDetailRow('Experience', vet.experienceString),
              _VetDetailRow('Specialties', vet.specialtiesString),
              _VetDetailRow('Rating', '${vet.rating}/5.0 (${vet.reviewCount} reviews)'),
              _VetDetailRow('Consultation Fee', '\$${vet.consultationFee.toStringAsFixed(0)}'),
              _VetDetailRow('Status', vet.isAvailable ? 'Available' : 'Currently Busy'),
              if (vet.bio != null && vet.bio!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'About:',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(vet.bio!),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          if (vet.isAvailable)
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.push('/book-appointment/${vet.id}');
              },
              child: const Text('Book Appointment'),
            ),
        ],
      ),
    );
  }
}

class _VetDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _VetDetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class AppointmentsTab extends ConsumerStatefulWidget {
  const AppointmentsTab({super.key});

  @override
  ConsumerState<AppointmentsTab> createState() => _AppointmentsTabState();
}

class _AppointmentsTabState extends ConsumerState<AppointmentsTab> {
  bool _showUpcoming = true;

  @override
  Widget build(BuildContext context) {
    final appointmentsAsync = ref.watch(appointmentsProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(appointmentsProvider.notifier).refresh(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Toggle
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: true,
                        label: Text('Upcoming'),
                        icon: Icon(Icons.schedule),
                      ),
                      ButtonSegment(
                        value: false,
                        label: Text('Past'),
                        icon: Icon(Icons.history),
                      ),
                    ],
                    selected: {_showUpcoming},
                    onSelectionChanged: (Set<bool> selection) {
                      setState(() {
                        _showUpcoming = selection.first;
                      });
                      ref.read(appointmentsProvider.notifier).loadAppointments(
                        upcoming: _showUpcoming,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Appointments List (Simplified for debugging)
          Expanded(
            child: appointmentsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text('Error: $error'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => ref.refresh(appointmentsProvider),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
              data: (appointments) {
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: appointments.length,
                  itemBuilder: (context, index) {
                    final appointment = appointments[index];
                    return Card(
                      child: ListTile(
                        title: Text(appointment.vetName ?? 'Unknown Vet'),
                        subtitle: Text('${appointment.petName ?? 'Unknown Pet'} - ${appointment.appointmentDate}'),
                        trailing: Text(appointment.statusDisplayName),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAppointmentDetails(Appointment appointment) {
    showDialog(
      context: context,
      builder: (context) => _AppointmentDetailsDialog(appointment: appointment),
    );
  }

  Future<void> _cancelAppointment(Appointment appointment) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Appointment'),
        content: Text(
          'Are you sure you want to cancel the appointment with ${appointment.vetName} on ${DateFormat('MMM d, y').format(appointment.appointmentDate)} at ${appointment.timeSlot}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
    
    if (confirmed == true) {
      try {
        await ref.read(appointmentsProvider.notifier).cancelAppointment(appointment.id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Appointment cancelled successfully'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to cancel appointment: $error'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}

class _AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback? onTap;
  final VoidCallback? onCancel;

  const _AppointmentCard({
    required this.appointment,
    this.onTap,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment.vetName ?? 'Unknown Vet',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (appointment.vetClinic != null)
                          Text(
                            appointment.vetClinic!,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                          ),
                      ],
                    ),
                  ),
                  _StatusBadge(status: appointment.status),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Appointment Details
              Row(
                children: [
                  Icon(
                    Icons.pets,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    appointment.petName ?? 'Unknown Pet',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.medical_services,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    appointment.typeDisplayName,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    DateFormat('MMM d, y').format(appointment.appointmentDate),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    appointment.timeSlot,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              
              if (appointment.reason != null) ...[
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.note,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        appointment.reason!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ],
              
              // Action Buttons
              if (onCancel != null) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: onCancel,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                      child: const Text('Cancel'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final AppointmentStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    
    switch (status) {
      case AppointmentStatus.scheduled:
        backgroundColor = Colors.blue.shade100;
        textColor = Colors.blue.shade700;
        break;
      case AppointmentStatus.confirmed:
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade700;
        break;
      case AppointmentStatus.inProgress:
        backgroundColor = Colors.orange.shade100;
        textColor = Colors.orange.shade700;
        break;
      case AppointmentStatus.completed:
        backgroundColor = Colors.grey.shade200;
        textColor = Colors.grey.shade700;
        break;
      case AppointmentStatus.cancelled:
        backgroundColor = Colors.red.shade100;
        textColor = Colors.red.shade700;
        break;
      case AppointmentStatus.noShow:
        backgroundColor = Colors.red.shade100;
        textColor = Colors.red.shade700;
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.name.split('_').map((word) => 
            word[0].toUpperCase() + word.substring(1)).join(' '),
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _AppointmentDetailsDialog extends StatelessWidget {
  final Appointment appointment;

  const _AppointmentDetailsDialog({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Appointment Details'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _VetDetailRow('Pet', appointment.petName ?? 'Unknown'),
            _VetDetailRow('Veterinarian', appointment.vetName ?? 'Unknown'),
            _VetDetailRow('Clinic', appointment.vetClinic ?? 'Unknown'),
            _VetDetailRow('Date', DateFormat('EEEE, MMMM d, y').format(appointment.appointmentDate)),
            _VetDetailRow('Time', appointment.timeSlot),
            _VetDetailRow('Type', appointment.typeDisplayName),
            _VetDetailRow('Status', appointment.statusDisplayName),
            _VetDetailRow('Fee', '\$${appointment.consultationFee.toStringAsFixed(2)}'),
            if (appointment.reason != null)
              _VetDetailRow('Reason', appointment.reason!),
            if (appointment.notes != null)
              _VetDetailRow('Notes', appointment.notes!),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.go('/login');
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Profile - Coming Soon!'),
      ),
    );
  }
}
