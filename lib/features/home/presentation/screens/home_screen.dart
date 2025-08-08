import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/providers/user_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, ${user?.name ?? ''}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 20),
                _buildOngoingEventCard(),
                const SizedBox(height: 20),
                _buildUpcomingEvents(),
                const SizedBox(height: 20),
                _buildToolsGrid(context),
                const SizedBox(height: 20),
                _buildAnnouncements(),
                const SizedBox(height: 20),
                _buildCompetitions(),
                const SizedBox(height: 20),
                _buildImportantLinks(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOngoingEventCard() {
    return _buildBannerCard(
      imageUrl:
          'https://images.unsplash.com/photo-1523240795612-9a054b0db644?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      title: 'Ongoing Event',
      eventName: 'Flutter Workshop',
      location: 'Room 301',
      time: '10:00 AM - 12:00 PM',
    );
  }

  Widget _buildUpcomingEvents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Upcoming Events',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: () {}, child: const Text('View All')),
          ],
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return _buildBannerCard(
                imageUrl:
                    'https://images.unsplash.com/photo-1511578314322-379afb476865?q=80&w=2062&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                title: 'Upcoming Event',
                eventName: 'Event $index',
                location: 'Online',
                time: 'Tomorrow',
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildToolsGrid(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Tools', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        GridView.count(
          physics: const NeverScrollableScrollPhysics(), // Disable scrolling
          shrinkWrap: true,
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildToolItem(
              context,
              icon: Icons.chat,
              label: 'Chatbot',
              route: '/chatbot',
            ),
            _buildToolItem(
              context,
              icon: Icons.forum,
              label: 'Forum',
              route: '/forum',
            ),
            _buildToolItem(
              context,
              icon: Icons.folder,
              label: 'Resources',
              route: '/resources',
            ),
            _buildToolItem(
              context,
              icon: Icons.work,
              label: 'Workshops',
              route: '/workshops',
            ),
            _buildToolItem(
              context,
              icon: Icons.credit_card,
              label: 'Cards',
              route: '/cards',
            ),
            _buildToolItem(
              context,
              icon: Icons.schedule,
              label: 'Routine',
              route: '/routine',
            ),
            _buildToolItem(
              context,
              icon: Icons.check_circle,
              label: 'Attendance',
              route: '/attendance',
            ),
            _buildToolItem(
              context,
              icon: Icons.more_horiz,
              label: 'More',
              route: '/more',
            ),
            _buildToolItem(
              context,
              icon: Icons.apps,
              label: 'Apps',
              route: '/apps',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildToolItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
  }) {
    return InkWell(
      onTap: () => context.push(route),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50),
          const SizedBox(height: 5),
          Text(label),
        ],
      ),
    );
  }

  Widget _buildBannerCard({
    required String imageUrl,
    required String title,
    required String eventName,
    required String location,
    required String time,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        height: 200,
        width: 300,
        child: Stack(
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              decoration: BoxDecoration(color: Colors.black.withAlpha((255 * 0.5).round())),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    eventName,
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        location,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(time, style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnnouncements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Announcements',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: () {}, child: const Text('View All')),
          ],
        ),
        Card(
          child: ListTile(
            leading: Image.network(
              'https://images.unsplash.com/photo-1742268350485-40d64a33f5ed?q=80&w=774&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
            ),
            title: const Text('New Flutter version released'),
            subtitle: const Text('2 hours ago'),
          ),
        ),
      ],
    );
  }

  Widget _buildCompetitions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Competitions/Hackathons',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: () {}, child: const Text('View All')),
          ],
        ),
        Card(
          child: ListTile(
            leading: Image.network(
              'https://images.unsplash.com/photo-1754079133236-8aa9510adc35?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
            ),
            title: const Text('Hack a Festa'),
            subtitle: const Text('Starts in 2 days'),
          ),
        ),
      ],
    );
  }

  Widget _buildImportantLinks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Important Links',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Card(
          child: Column(
            children: const [
              ListTile(title: Text('Club Website')),
              ListTile(title: Text('Facebook Page')),
              ListTile(title: Text('Discord Server')),
            ],
          ),
        ),
      ],
    );
  }
}
