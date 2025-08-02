import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/pet.dart';
import '../../models/pet_health.dart';
import '../../providers/pet_provider.dart';
import '../../providers/pet_health_provider.dart';

class PetProfileScreen extends ConsumerStatefulWidget {
  final String petId;

  const PetProfileScreen({
    super.key,
    required this.petId,
  });

  @override
  ConsumerState<PetProfileScreen> createState() => _PetProfileScreenState();
}

class _PetProfileScreenState extends ConsumerState<PetProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final petState = ref.watch(petProvider);
    final healthProfileAsync = ref.watch(petHealthProfileProvider(widget.petId));

    final pet = petState.pets.where((p) => p.id == widget.petId).firstOrNull;
    
    return Scaffold(
      body: pet != null 
        ? _buildPetProfile(pet, healthProfileAsync)
        : Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.pets,
                size: 64,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              Text(
                'Pet not found',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(petProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPetProfile(Pet pet, AsyncValue<PetHealthProfile?> healthProfileAsync) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                pet.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: _buildPetHeader(pet, healthProfileAsync),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editPetProfile(pet),
              ),
            ],
          ),
        ];
      },
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Health'),
              Tab(text: 'Photos'),
              Tab(text: 'Activity'),
              Tab(text: 'Reminders'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOverviewTab(pet, healthProfileAsync),
                _buildHealthTab(pet),
                _buildPhotosTab(pet),
                _buildActivityTab(pet),
                _buildRemindersTab(pet),
              ],
            ),
          ),
        ],
      ),

    );
  }

  Widget _buildPetHeader(Pet pet, AsyncValue<PetHealthProfile?> healthProfileAsync) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.blue.shade400,
            Colors.blue.shade600,
          ],
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${pet.breed} • ${_calculateAge(pet.dateOfBirth)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    healthProfileAsync.when(
                      data: (profile) => profile != null
                          ? _buildHealthStatusBadge(profile.overallStatus)
                          : const SizedBox.shrink(),
                      loading: () => const SizedBox.shrink(),
                      error: (_, __) => const SizedBox.shrink(),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${pet.gender} • ${pet.weight} kg',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthStatusBadge(HealthStatus status) {
    Color color;
    switch (status) {
      case HealthStatus.excellent:
        color = Colors.green;
        break;
      case HealthStatus.good:
        color = Colors.lightGreen;
        break;
      case HealthStatus.fair:
        color = Colors.orange;
        break;
      case HealthStatus.poor:
        color = Colors.red;
        break;
      case HealthStatus.critical:
        color = Colors.red.shade800;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildOverviewTab(Pet pet, AsyncValue<PetHealthProfile?> healthProfileAsync) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBasicInfoCard(pet),
          const SizedBox(height: 16),
          healthProfileAsync.when(
            data: (profile) => profile != null
                ? _buildHealthOverviewCard(profile)
                : const SizedBox.shrink(),
            loading: () => const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfoCard(Pet pet) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Basic Information',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Type', pet.type.name.toUpperCase()),
            _buildInfoRow('Breed', pet.breed),
            _buildInfoRow('Gender', pet.gender.name.toUpperCase()),
            _buildInfoRow('Date of Birth', _formatDate(pet.dateOfBirth)),
            _buildInfoRow('Age', _calculateAge(pet.dateOfBirth)),
            _buildInfoRow('Weight', '${pet.weight} kg'),
            _buildInfoRow('Color', pet.color ?? 'Not specified'),
            if (pet.microchipId != null)
              _buildInfoRow('Microchip ID', pet.microchipId!),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.outline,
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

  Widget _buildHealthOverviewCard(PetHealthProfile profile) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Health Overview',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                _buildHealthStatusBadge(profile.overallStatus),
              ],
            ),
            const SizedBox(height: 16),
            if (profile.currentWeight != null)
              _buildHealthMetric(
                'Current Weight',
                '${profile.currentWeight!.toStringAsFixed(1)} kg',
                Icons.monitor_weight,
                Colors.blue,
              ),
            if (profile.activeAlerts.isNotEmpty)
              _buildHealthMetric(
                'Active Alerts',
                '${profile.activeAlerts.length} alert${profile.activeAlerts.length > 1 ? 's' : ''}',
                Icons.warning,
                Colors.red,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthMetric(String label, String value, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthTab(Pet pet) {
    return const Center(
      child: Text('Health tracking features coming soon'),
    );
  }

  Widget _buildPhotosTab(Pet pet) {
    return const Center(
      child: Text('Photo gallery coming soon'),
    );
  }

  Widget _buildActivityTab(Pet pet) {
    return const Center(
      child: Text('Activity tracking coming soon'),
    );
  }

  Widget _buildRemindersTab(Pet pet) {
    return const Center(
      child: Text('Care reminders coming soon'),
    );
  }

  void _editPetProfile(Pet pet) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit pet profile feature coming soon')),
    );
  }

  void _showAddDialog(Pet pet) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New'),
        content: const Text('What would you like to add?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _addWeightRecord();
            },
            child: const Text('Weight Record'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _addPhoto();
            },
            child: const Text('Photo'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _addActivity();
            },
            child: const Text('Activity'),
          ),
        ],
      ),
    );
  }

  void _addWeightRecord() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add weight record feature coming soon')),
    );
  }

  void _addPhoto() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add photo feature coming soon')),
    );
  }

  void _addActivity() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add activity feature coming soon')),
    );
  }

  String _calculateAge(DateTime dateOfBirth) {
    final now = DateTime.now();
    final difference = now.difference(dateOfBirth);
    final years = (difference.inDays / 365).floor();
    final months = ((difference.inDays % 365) / 30).floor();
    
    if (years > 0) {
      return '$years year${years > 1 ? 's' : ''} ${months > 0 ? '$months month${months > 1 ? 's' : ''}' : ''}';
    } else {
      return '$months month${months > 1 ? 's' : ''}';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
