import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/notification.dart';
import '../../providers/notification_provider.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notificationsAsync = ref.watch(notificationsProvider);
    final unreadNotificationsAsync = ref.watch(unreadNotificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showNotificationSettings(context),
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              switch (value) {
                case 'mark_all_read':
                  await ref.read(notificationsProvider.notifier).markAllAsRead();
                  break;
                case 'refresh':
                  await ref.read(notificationsProvider.notifier).refreshNotifications();
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'mark_all_read',
                child: Row(
                  children: [
                    Icon(Icons.mark_email_read),
                    SizedBox(width: 8),
                    Text('Mark All Read'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'refresh',
                child: Row(
                  children: [
                    Icon(Icons.refresh),
                    SizedBox(width: 8),
                    Text('Refresh'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('All'),
                  const SizedBox(width: 4),
                  Consumer(
                    builder: (context, ref, child) {
                      final unreadCount = ref.watch(unreadNotificationsCountProvider);
                      return unreadCount.when(
                        data: (count) => count > 0
                            ? Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.error,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  count.toString(),
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.onError,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      );
                    },
                  ),
                ],
              ),
            ),
            const Tab(text: 'Unread'),
            const Tab(text: 'Important'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // All notifications
          _buildNotificationsList(notificationsAsync, showAll: true),
          // Unread notifications
          _buildNotificationsList(unreadNotificationsAsync, showAll: false),
          // Important notifications
          _buildImportantNotifications(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createTestNotification(),
        icon: const Icon(Icons.add),
        label: const Text('Test Notification'),
      ),
    );
  }

  Widget _buildNotificationsList(AsyncValue<List<PushNotification>> notificationsAsync, {required bool showAll}) {
    return notificationsAsync.when(
      data: (notifications) {
        if (notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  showAll ? Icons.notifications_none : Icons.mark_email_read,
                  size: 64,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(height: 16),
                Text(
                  showAll ? 'No notifications yet' : 'All caught up!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  showAll 
                      ? 'You\'ll see notifications about appointments, medications, and messages here.'
                      : 'You have no unread notifications.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => ref.read(notificationsProvider.notifier).refreshNotifications(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return _NotificationCard(
                notification: notification,
                onTap: () => _handleNotificationTap(notification),
                onMarkAsRead: () => ref.read(notificationsProvider.notifier).markAsRead(notification.id),
                onArchive: () => ref.read(notificationsProvider.notifier).archiveNotification(notification.id),
                onDelete: () => ref.read(notificationsProvider.notifier).deleteNotification(notification.id),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load notifications',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(notificationsProvider.notifier).refreshNotifications(),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImportantNotifications() {
    return Consumer(
      builder: (context, ref, child) {
        final notificationsAsync = ref.watch(notificationsProvider);
        
        return notificationsAsync.when(
          data: (notifications) {
            final importantNotifications = notifications.where((notification) =>
                notification.priority == NotificationPriority.high ||
                notification.priority == NotificationPriority.urgent).toList();
            
            return _buildNotificationsList(AsyncValue.data(importantNotifications), showAll: false);
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(
            child: Text('Error: $error'),
          ),
        );
      },
    );
  }

  void _handleNotificationTap(PushNotification notification) {
    // Mark as read if not already read
    if (!notification.isRead) {
      ref.read(notificationsProvider.notifier).markAsRead(notification.id);
    }

    // Handle deep link navigation
    if (notification.deepLink != null) {
      context.push(notification.deepLink!);
    } else {
      // Show notification details dialog
      _showNotificationDetails(notification);
    }
  }

  void _showNotificationDetails(PushNotification notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(notification.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notification.body),
            const SizedBox(height: 16),
            Text(
              'Type: ${notification.typeDisplayName}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              'Priority: ${notification.priorityDisplayName}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              'Created: ${_formatDateTime(notification.createdAt)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (notification.data != null && notification.data!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Additional Data:',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              ...notification.data!.entries.map((entry) =>
                Text(
                  '${entry.key}: ${entry.value}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          if (notification.actions.isNotEmpty)
            ...notification.actions.map((action) =>
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _handleNotificationAction(action, notification);
                },
                child: Text(action.title),
              ),
            ),
        ],
      ),
    );
  }

  void _handleNotificationAction(NotificationAction action, PushNotification notification) {
    switch (action.action) {
      case 'view_appointment':
        context.push('/appointments/${action.data?['appointmentId']}');
        break;
      case 'reschedule_appointment':
        context.push('/book-appointment/reschedule/${action.data?['appointmentId']}');
        break;
      case 'mark_medication_given':
        _markMedicationGiven(action.data?['medicationId']);
        break;
      case 'snooze_medication':
        _snoozeMedicationReminder(action.data?['medicationId'], action.data?['snoozeMinutes'] ?? 30);
        break;
      case 'schedule_vaccination':
        context.push('/book-appointment/1?petId=${action.data?['petId']}&type=vaccination');
        break;
      case 'view_vaccination_records':
        context.push('/medical-records?petId=${action.data?['petId']}');
        break;
      case 'reply_message':
        context.push('/chat/${action.data?['conversationId']}');
        break;
      case 'view_conversation':
        context.push('/chat/${action.data?['conversationId']}');
        break;
      case 'view_payment_receipt':
        context.push('/payments/${action.data?['paymentId']}');
        break;
      case 'contact_vet':
        context.push('/chat/${action.data?['vetId']}');
        break;
      case 'view_medication':
        context.push('/medical-records?medicationId=${action.data?['medicationId']}');
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Action: ${action.title}')),
        );
    }
  }

  void _markMedicationGiven(String? medicationId) {
    if (medicationId != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Medication marked as given')),
      );
    }
  }

  void _snoozeMedicationReminder(String? medicationId, int minutes) {
    if (medicationId != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Medication reminder snoozed for $minutes minutes')),
      );
    }
  }

  void _showNotificationSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const NotificationSettingsSheet(),
    );
  }

  void _createTestNotification() async {
    final request = CreateNotificationRequest(
      userId: 'demo-user',
      title: 'Test Notification',
      body: 'This is a test notification created at ${DateTime.now().toString().substring(11, 19)}',
      type: NotificationType.systemUpdate,
      priority: NotificationPriority.normal,
      actions: [
        NotificationAction(
          id: 'dismiss',
          title: 'Dismiss',
          action: 'dismiss',
        ),
      ],
    );

    try {
      await ref.read(notificationsProvider.notifier).createNotification(request);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Test notification created')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating notification: $error')),
        );
      }
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}

class _NotificationCard extends StatelessWidget {
  final PushNotification notification;
  final VoidCallback onTap;
  final VoidCallback onMarkAsRead;
  final VoidCallback onArchive;
  final VoidCallback onDelete;

  const _NotificationCard({
    required this.notification,
    required this.onTap,
    required this.onMarkAsRead,
    required this.onArchive,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Dismissible(
        key: Key(notification.id),
        background: Container(
          color: Colors.green,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 20),
          child: const Icon(Icons.mark_email_read, color: Colors.white),
        ),
        secondaryBackground: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            onMarkAsRead();
            return false;
          } else {
            return await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Delete Notification'),
                content: const Text('Are you sure you want to delete this notification?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text('Delete'),
                  ),
                ],
              ),
            ) ?? false;
          }
        },
        onDismissed: (direction) {
          if (direction == DismissDirection.endToStart) {
            onDelete();
          }
        },
        child: ListTile(
          leading: _buildNotificationIcon(),
          title: Text(
            notification.title,
            style: TextStyle(
              fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notification.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    notification.typeDisplayName,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getTypeColor(context),
                    ),
                  ),
                  const Text(' • '),
                  Text(
                    _formatDateTime(notification.createdAt),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  if (notification.priority == NotificationPriority.high ||
                      notification.priority == NotificationPriority.urgent) ...[
                    const Text(' • '),
                    Icon(
                      Icons.priority_high,
                      size: 16,
                      color: notification.priority == NotificationPriority.urgent
                          ? Colors.red
                          : Colors.orange,
                    ),
                  ],
                ],
              ),
            ],
          ),
          trailing: notification.isRead
              ? null
              : Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
          onTap: onTap,
        ),
      ),
    );
  }

  Widget _buildNotificationIcon() {
    IconData iconData;
    Color? iconColor;

    switch (notification.type) {
      case NotificationType.appointmentReminder:
        iconData = Icons.event;
        iconColor = Colors.blue;
        break;
      case NotificationType.medicationReminder:
        iconData = Icons.medication;
        iconColor = Colors.green;
        break;
      case NotificationType.vaccinationDue:
        iconData = Icons.vaccines;
        iconColor = Colors.purple;
        break;
      case NotificationType.newMessage:
        iconData = Icons.message;
        iconColor = Colors.teal;
        break;
      case NotificationType.appointmentConfirmed:
        iconData = Icons.check_circle;
        iconColor = Colors.green;
        break;
      case NotificationType.appointmentCancelled:
        iconData = Icons.cancel;
        iconColor = Colors.red;
        break;
      case NotificationType.paymentReceived:
        iconData = Icons.payment;
        iconColor = Colors.green;
        break;
      case NotificationType.healthAlert:
        iconData = Icons.health_and_safety;
        iconColor = Colors.orange;
        break;
      case NotificationType.systemUpdate:
        iconData = Icons.system_update;
        iconColor = Colors.grey;
        break;
      case NotificationType.promotionalOffer:
        iconData = Icons.local_offer;
        iconColor = Colors.amber;
        break;
    }

    return CircleAvatar(
      backgroundColor: iconColor?.withOpacity(0.1),
      child: Icon(iconData, color: iconColor, size: 20),
    );
  }

  Color _getTypeColor(BuildContext context) {
    switch (notification.type) {
      case NotificationType.appointmentReminder:
        return Colors.blue;
      case NotificationType.medicationReminder:
        return Colors.green;
      case NotificationType.vaccinationDue:
        return Colors.purple;
      case NotificationType.newMessage:
        return Colors.teal;
      case NotificationType.healthAlert:
        return Colors.orange;
      default:
        return Theme.of(context).colorScheme.outline;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}

class NotificationSettingsSheet extends ConsumerWidget {
  const NotificationSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(notificationSettingsProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      'Notification Settings',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: settingsAsync.when(
                  data: (settings) => ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildSettingsSection(
                        context,
                        ref,
                        'General',
                        [
                          _buildSwitchTile(
                            context,
                            ref,
                            'Push Notifications',
                            'Receive notifications on this device',
                            Icons.notifications,
                            settings.pushNotificationsEnabled,
                            (value) => ref.read(notificationSettingsProvider.notifier)
                                .togglePushNotifications(value),
                          ),
                          _buildSwitchTile(
                            context,
                            ref,
                            'Email Notifications',
                            'Receive notifications via email',
                            Icons.email,
                            settings.emailNotificationsEnabled,
                            (value) => ref.read(notificationSettingsProvider.notifier)
                                .updateSettings(settings.copyWith(emailNotificationsEnabled: value)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildSettingsSection(
                        context,
                        ref,
                        'Notification Types',
                        NotificationType.values.map((type) =>
                          _buildSwitchTile(
                            context,
                            ref,
                            _getTypeDisplayName(type),
                            _getTypeDescription(type),
                            _getTypeIcon(type),
                            settings.isTypeEnabled(type),
                            (value) => ref.read(notificationSettingsProvider.notifier)
                                .toggleNotificationType(type, value),
                          ),
                        ).toList(),
                      ),
                      const SizedBox(height: 24),
                      _buildQuietHoursSection(context, ref, settings),
                    ],
                  ),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Center(
                    child: Text('Error loading settings: $error'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSettingsSection(BuildContext context, WidgetRef ref, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _buildSwitchTile(
    BuildContext context,
    WidgetRef ref,
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildQuietHoursSection(BuildContext context, WidgetRef ref, NotificationSettings settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quiet Hours',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ListTile(
          leading: const Icon(Icons.bedtime),
          title: const Text('Do Not Disturb'),
          subtitle: Text(
            settings.quietHours != null
                ? 'Active from ${settings.quietHours!.displayText}'
                : 'Not configured',
          ),
          trailing: Switch(
            value: settings.quietHours != null,
            onChanged: (value) {
              if (value) {
                // Set default quiet hours (10 PM - 8 AM)
                final quietHours = QuietHours(
                  startHour: 22,
                  startMinute: 0,
                  endHour: 8,
                  endMinute: 0,
                  enabledDays: [1, 2, 3, 4, 5, 6, 7],
                );
                ref.read(notificationSettingsProvider.notifier).updateQuietHours(quietHours);
              } else {
                ref.read(notificationSettingsProvider.notifier).updateQuietHours(null);
              }
            },
          ),
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }

  String _getTypeDisplayName(NotificationType type) {
    switch (type) {
      case NotificationType.appointmentReminder:
        return 'Appointment Reminders';
      case NotificationType.medicationReminder:
        return 'Medication Reminders';
      case NotificationType.vaccinationDue:
        return 'Vaccination Alerts';
      case NotificationType.newMessage:
        return 'New Messages';
      case NotificationType.appointmentConfirmed:
        return 'Appointment Updates';
      case NotificationType.appointmentCancelled:
        return 'Appointment Cancellations';
      case NotificationType.paymentReceived:
        return 'Payment Confirmations';
      case NotificationType.healthAlert:
        return 'Health Alerts';
      case NotificationType.systemUpdate:
        return 'System Updates';
      case NotificationType.promotionalOffer:
        return 'Promotional Offers';
    }
  }

  String _getTypeDescription(NotificationType type) {
    switch (type) {
      case NotificationType.appointmentReminder:
        return 'Reminders about upcoming appointments';
      case NotificationType.medicationReminder:
        return 'Reminders to give pet medications';
      case NotificationType.vaccinationDue:
        return 'Alerts when vaccinations are due';
      case NotificationType.newMessage:
        return 'New messages from veterinarians';
      case NotificationType.appointmentConfirmed:
        return 'Confirmations and appointment updates';
      case NotificationType.appointmentCancelled:
        return 'Notifications about cancelled appointments';
      case NotificationType.paymentReceived:
        return 'Payment and billing confirmations';
      case NotificationType.healthAlert:
        return 'Important health-related alerts';
      case NotificationType.systemUpdate:
        return 'App updates and maintenance notices';
      case NotificationType.promotionalOffer:
        return 'Special offers and promotions';
    }
  }

  IconData _getTypeIcon(NotificationType type) {
    switch (type) {
      case NotificationType.appointmentReminder:
        return Icons.event;
      case NotificationType.medicationReminder:
        return Icons.medication;
      case NotificationType.vaccinationDue:
        return Icons.vaccines;
      case NotificationType.newMessage:
        return Icons.message;
      case NotificationType.appointmentConfirmed:
        return Icons.check_circle;
      case NotificationType.appointmentCancelled:
        return Icons.cancel;
      case NotificationType.paymentReceived:
        return Icons.payment;
      case NotificationType.healthAlert:
        return Icons.health_and_safety;
      case NotificationType.systemUpdate:
        return Icons.system_update;
      case NotificationType.promotionalOffer:
        return Icons.local_offer;
    }
  }
}
