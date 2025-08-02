import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../models/chat.dart';
import '../../providers/chat_provider.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen>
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
    final unreadCountAsync = ref.watch(unreadMessageCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Messages'),
            const SizedBox(width: 8),
            unreadCountAsync.when(
              loading: () => const SizedBox(),
              error: (error, stack) => const SizedBox(),
              data: (count) => count > 0
                  ? Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        count.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : const SizedBox(),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_comment),
            onPressed: () => _showNewConversationDialog(),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'All'),
            Tab(text: 'Archived'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ConversationsList(status: ConversationStatus.active),
          _ConversationsList(),
          _ConversationsList(includeArchived: true),
        ],
      ),
    );
  }

  void _showNewConversationDialog() {
    showDialog(
      context: context,
      builder: (context) => const _NewConversationDialog(),
    );
  }
}

class _ConversationsList extends ConsumerWidget {
  final ConversationStatus? status;
  final bool includeArchived;

  const _ConversationsList({
    this.status,
    this.includeArchived = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversationsAsync = ref.watch(chatConversationsProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.refresh(chatConversationsProvider);
      },
      child: conversationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error loading conversations: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(chatConversationsProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (conversations) {
          var filteredConversations = conversations;

          // Apply filters
          if (status != null) {
            filteredConversations = conversations
                .where((conv) => conv.status == status)
                .toList();
          }

          if (!includeArchived) {
            filteredConversations = filteredConversations
                .where((conv) => !conv.isArchived)
                .toList();
          } else if (includeArchived && status == null) {
            // Show only archived conversations in archived tab
            filteredConversations = conversations
                .where((conv) => conv.isArchived)
                .toList();
          }

          if (filteredConversations.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    status == ConversationStatus.active
                        ? Icons.chat_bubble_outline
                        : includeArchived
                            ? Icons.archive
                            : Icons.forum,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    status == ConversationStatus.active
                        ? 'No active conversations'
                        : includeArchived
                            ? 'No archived conversations'
                            : 'No conversations yet',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    status == ConversationStatus.active
                        ? 'Start a conversation with your vet'
                        : includeArchived
                            ? 'Archived conversations will appear here'
                            : 'Your conversations with vets will appear here',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  if (status == ConversationStatus.active) ...[
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => _showNewConversationDialog(context),
                      child: const Text('Start Conversation'),
                    ),
                  ],
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: filteredConversations.length,
            itemBuilder: (context, index) {
              final conversation = filteredConversations[index];
              return _ConversationCard(conversation: conversation);
            },
          );
        },
      ),
    );
  }

  void _showNewConversationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const _NewConversationDialog(),
    );
  }
}

class _ConversationCard extends ConsumerWidget {
  final ChatConversation conversation;

  const _ConversationCard({required this.conversation});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Stack(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFF2E7D32),
              child: Text(
                conversation.title[0].toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            if (conversation.hasUnreadMessages)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      conversation.unreadCount > 9 ? '9+' : conversation.unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                conversation.title,
                style: TextStyle(
                  fontWeight: conversation.hasUnreadMessages 
                      ? FontWeight.bold 
                      : FontWeight.normal,
                ),
              ),
            ),
            _ConversationTypeChip(type: conversation.type),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (conversation.lastMessage != null) ...[
              const SizedBox(height: 4),
              Text(
                conversation.lastMessage!.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: conversation.hasUnreadMessages 
                      ? FontWeight.w500 
                      : FontWeight.normal,
                ),
              ),
            ],
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  conversation.lastMessageAt != null
                      ? _formatTime(conversation.lastMessageAt!)
                      : _formatTime(conversation.createdAt),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                _ConversationStatusChip(status: conversation.status),
              ],
            ),
          ],
        ),
        onTap: () {
          // Mark as read when opening
          if (conversation.hasUnreadMessages) {
            ref.read(chatConversationsProvider.notifier)
                .markConversationAsRead(conversation.id);
          }
          
          // Navigate to conversation detail
          context.push('/chat/${conversation.id}');
        },
        onLongPress: () => _showConversationOptions(context, ref, conversation),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return DateFormat('MMM dd').format(dateTime);
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  void _showConversationOptions(BuildContext context, WidgetRef ref, ChatConversation conversation) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.mark_email_read),
            title: Text(conversation.hasUnreadMessages ? 'Mark as Read' : 'Mark as Unread'),
            onTap: () {
              Navigator.pop(context);
              if (conversation.hasUnreadMessages) {
                ref.read(chatConversationsProvider.notifier)
                    .markConversationAsRead(conversation.id);
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.archive),
            title: const Text('Archive'),
            onTap: () {
              Navigator.pop(context);
              ref.read(chatConversationsProvider.notifier)
                  .archiveConversation(conversation.id);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Conversation archived')),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Details'),
            onTap: () {
              Navigator.pop(context);
              _showConversationDetails(context, conversation);
            },
          ),
        ],
      ),
    );
  }

  void _showConversationDetails(BuildContext context, ChatConversation conversation) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Conversation Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: ${conversation.title}'),
            const SizedBox(height: 8),
            Text('Type: ${conversation.type.name}'),
            const SizedBox(height: 8),
            Text('Status: ${conversation.status.name}'),
            const SizedBox(height: 8),
            Text('Created: ${DateFormat('MMM dd, yyyy HH:mm').format(conversation.createdAt)}'),
            if (conversation.lastMessageAt != null)
              Text('Last message: ${DateFormat('MMM dd, yyyy HH:mm').format(conversation.lastMessageAt!)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _ConversationTypeChip extends StatelessWidget {
  final ConversationType type;

  const _ConversationTypeChip({required this.type});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;

    switch (type) {
      case ConversationType.emergency:
        color = Colors.red;
        label = 'Emergency';
        break;
      case ConversationType.consultation:
        color = Colors.blue;
        label = 'Consultation';
        break;
      case ConversationType.followUp:
        color = Colors.orange;
        label = 'Follow-up';
        break;
      case ConversationType.appointmentRelated:
        color = Colors.purple;
        label = 'Appointment';
        break;
      case ConversationType.general:
        color = Colors.grey;
        label = 'General';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ConversationStatusChip extends StatelessWidget {
  final ConversationStatus status;

  const _ConversationStatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (status) {
      case ConversationStatus.active:
        color = Colors.green;
        icon = Icons.circle;
        break;
      case ConversationStatus.waiting:
        color = Colors.orange;
        icon = Icons.schedule;
        break;
      case ConversationStatus.closed:
        color = Colors.grey;
        icon = Icons.check_circle;
        break;
      case ConversationStatus.archived:
        color = Colors.grey;
        icon = Icons.archive;
        break;
    }

    return Icon(
      icon,
      size: 12,
      color: color,
    );
  }
}

class _NewConversationDialog extends ConsumerStatefulWidget {
  const _NewConversationDialog();

  @override
  ConsumerState<_NewConversationDialog> createState() => _NewConversationDialogState();
}

class _NewConversationDialogState extends ConsumerState<_NewConversationDialog> {
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  ConversationType _selectedType = ConversationType.general;
  String? _selectedVetId;
  String? _selectedPetId;
  bool _isCreating = false;

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Conversation'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Conversation Title',
                hintText: 'e.g., Question about Max\'s medication',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<ConversationType>(
              value: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Type',
              ),
              items: ConversationType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(_getTypeDisplayName(type)),
                );
              }).toList(),
              onChanged: (type) {
                if (type != null) {
                  setState(() => _selectedType = type);
                }
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _messageController,
              decoration: const InputDecoration(
                labelText: 'Initial Message (Optional)',
                hintText: 'Start your conversation...',
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isCreating ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isCreating || _titleController.text.trim().isEmpty
              ? null
              : _createConversation,
          child: _isCreating
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Create'),
        ),
      ],
    );
  }

  String _getTypeDisplayName(ConversationType type) {
    switch (type) {
      case ConversationType.consultation:
        return 'Consultation';
      case ConversationType.followUp:
        return 'Follow-up';
      case ConversationType.emergency:
        return 'Emergency';
      case ConversationType.general:
        return 'General';
      case ConversationType.appointmentRelated:
        return 'Appointment Related';
    }
  }

  Future<void> _createConversation() async {
    setState(() => _isCreating = true);

    try {
      final request = CreateConversationRequest(
        vetId: '1', // Default to first vet for demo
        petId: _selectedPetId,
        title: _titleController.text.trim(),
        type: _selectedType,
        initialMessage: _messageController.text.trim().isNotEmpty 
            ? _messageController.text.trim() 
            : null,
      );

      final conversation = await ref
          .read(chatConversationsProvider.notifier)
          .createConversation(request);

      if (mounted) {
        Navigator.pop(context);
        context.push('/chat/${conversation.id}');
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating conversation: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isCreating = false);
      }
    }
  }
}
