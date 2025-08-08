import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Notification {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  bool isRead;
  bool isStarred;

  Notification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isRead = false,
    this.isStarred = false,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Notification> _notifications = [
    Notification(
      id: '1',
      title: 'New Event: Annual Gala',
      body:
          'Join us for our annual gala dinner on December 15th. RSVP by November 30th. More info at https://facebook.com/hh-abir',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
      isStarred: false,
    ),
    Notification(
      id: '2',
      title: 'Important Update: Club Meeting',
      body:
          'The weekly club meeting has been rescheduled to Friday at 4 PM. Check details here: https://github.com/hh-abir',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false,
      isStarred: true,
    ),
    Notification(
      id: '3',
      title: 'Reminder: Membership Renewal',
      body:
          'Your membership is due for renewal on October 1st. Renew now to continue enjoying benefits. Visit https://example.com/renewal',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
      isStarred: false,
    ),
    Notification(
      id: '4',
      title: 'New Blog Post: Flutter Development Tips',
      body:
          'Check out our latest blog post on best practices for Flutter development. Read it here: https://facebook.com/blog/flutter-tips',
      timestamp: DateTime.now().subtract(const Duration(days: 5)),
      isRead: false,
      isStarred: true,
    ),
    Notification(
      id: '5',
      title: 'Welcome to the Club!',
      body:
          'We are excited to have you as a new member of our club. Explore our activities and events. Learn more at https://example.com/welcome',
      timestamp: DateTime.now().subtract(const Duration(days: 7)),
      isRead: true,
      isStarred: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere(
        (notification) => notification.id == id,
      );
      if (index != -1) {
        _notifications[index].isRead = true;
      }
    });
  }

  void _toggleStar(String id) {
    setState(() {
      final index = _notifications.indexWhere(
        (notification) => notification.id == id,
      );
      if (index != -1) {
        _notifications[index].isStarred = !_notifications[index].isStarred;
      }
    });
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  void _showNotificationDetails(
    BuildContext context,
    Notification notification,
  ) {
    _markAsRead(notification.id);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(notification.title),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.body,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  _formatTimestamp(notification.timestamp),
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                // Add clickable links
                ..._buildClickableLinks(notification.body, context),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  List<Widget> _buildClickableLinks(String text, BuildContext context) {
    final RegExp urlRegex = RegExp(
      r'(https?://(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?://[a-zA-Z0-9]+\.[^\s]{2,}|[a-zA-Z0-9]+\.[^\s]{2,})',
    );
    final Iterable<RegExpMatch> matches = urlRegex.allMatches(text);
    final List<Widget> linkWidgets = [];

    for (final match in matches) {
      final String url = match.group(0)!;
      linkWidgets.add(
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: InkWell(
            onTap: () async {
              if (await canLaunchUrl(Uri.parse(url))) {
                await launchUrl(Uri.parse(url));
              } else {
                _showSnackBar(context, 'Could not launch $url');
              }
            },
            child: Text(
              url,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      );
    }
    return linkWidgets;
  }

  @override
  Widget build(BuildContext context) {
    final inboxNotifications = _notifications;
    final starredNotifications = _notifications
        .where((n) => n.isStarred)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Inbox'),
            Tab(text: 'Starred'),
          ],
          labelColor: Theme.of(context).colorScheme.primary,
          unselectedLabelColor: Theme.of(context).colorScheme.onSurfaceVariant,
          indicatorColor: Theme.of(context).colorScheme.primary,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationList(inboxNotifications),
          _buildNotificationList(starredNotifications),
        ],
      ),
    );
  }

  Widget _buildNotificationList(List<Notification> notifications) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          color: notification.isRead
              ? Theme.of(context).cardColor
              : Theme.of(
                  context,
                ).colorScheme.primaryContainer, // Different color for unread
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: InkWell(
            onTap: () => _showNotificationDetails(
              context,
              notification,
            ), // Show details on tap
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  CircleAvatar(
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.secondaryContainer,
                    child: Text(
                      notification.title.isNotEmpty
                          ? notification.title[0].toUpperCase()
                          : '',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  // Notification Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notification.title,
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                fontWeight: notification.isRead
                                    ? FontWeight.normal
                                    : FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          notification.body,
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8.0),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Text(
                            _formatTimestamp(notification.timestamp),
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Star Button
                  IconButton(
                    icon: Icon(
                      notification.isStarred ? Icons.star : Icons.star_border,
                      color: notification.isStarred
                          ? Colors.amber
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () => _toggleStar(notification.id),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
