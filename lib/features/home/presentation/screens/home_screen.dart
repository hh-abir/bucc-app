import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../auth/presentation/providers/user_provider.dart';
import 'package:bucc_app/features/routine/domain/entities/course_model.dart';
import 'package:bucc_app/features/routine/presentation/providers/routine_provider.dart';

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
                _buildOngoingClassCard(ref), // New: Ongoing Class Card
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

  Widget _buildOngoingClassCard(WidgetRef ref) {
    final addedCoursesAsyncValue = ref.watch(addedCoursesProvider);

    return addedCoursesAsyncValue.when(
      data: (addedCourses) {
        final now = DateTime.now();
        final currentDay = _getDayName(now.weekday);
        final currentTime = TimeOfDay.fromDateTime(now);

        Course? ongoingCourse;
        String? ongoingRoom;
        String? ongoingTime;

        for (var course in addedCourses) {
          final classSchedules = course.sectionSchedule?.classSchedules ?? [];
          final labSchedules = course.labSchedules ?? [];

          for (var schedule in classSchedules) {
            if (schedule.day?.toLowerCase() == currentDay.toLowerCase()) {
              final startTime = _parseAmPmTime(schedule.startTime ?? '');
              final endTime = _parseAmPmTime(schedule.endTime ?? '');

              if (_isTimeBetween(currentTime, startTime, endTime)) {
                ongoingCourse = course;
                ongoingRoom = course.roomName;
                ongoingTime =
                    '${_formatTime(schedule.startTime)} - ${_formatTime(schedule.endTime)}';
                break;
              }
            }
          }
          if (ongoingCourse != null) break;

          for (var schedule in labSchedules) {
            if (schedule.day?.toLowerCase() == currentDay.toLowerCase()) {
              final startTime = _parseAmPmTime(schedule.startTime ?? '');
              final endTime = _parseAmPmTime(schedule.endTime ?? '');

              if (_isTimeBetween(currentTime, startTime, endTime)) {
                ongoingCourse = course;
                ongoingRoom = course.labRoomName;
                ongoingTime =
                    '${_formatTime(schedule.startTime)} - ${_formatTime(schedule.endTime)}';
                break;
              }
            }
          }
          if (ongoingCourse != null) break;
        }

        if (ongoingCourse != null) {
          return _buildBannerCard(
            imageUrl:
                'https://images.unsplash.com/photo-1523240795612-9a054b0db644?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Placeholder image
            title: 'Ongoing Class',
            eventName:
                '${ongoingCourse.courseCode} - ${ongoingCourse.sectionName}',
            location: ongoingRoom ?? 'N/A',
            time: ongoingTime ?? 'N/A',
          );
        } else {
          return const SizedBox.shrink(); // No ongoing class
        }
      },
      loading: () => const CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return 'Monday';
      case DateTime.tuesday:
        return 'Tuesday';
      case DateTime.wednesday:
        return 'Wednesday';
      case DateTime.thursday:
        return 'Thursday';
      case DateTime.friday:
        return 'Friday';
      case DateTime.saturday:
        return 'Saturday';
      case DateTime.sunday:
        return 'Sunday';
      default:
        return '';
    }
  }

  TimeOfDay _parseAmPmTime(String timeString) {
    if (timeString.isEmpty) return const TimeOfDay(hour: 0, minute: 0);
    try {
      final format = DateFormat("HH:mm:ss"); // Changed format to HH:mm:ss
      final dateTime = format.parse(timeString);
      return TimeOfDay.fromDateTime(dateTime);
    } catch (e) {
      // Fallback for unexpected formats, or log the error
      print('Error parsing time: $timeString - $e');
      return const TimeOfDay(hour: 0, minute: 0);
    }
  }

  bool _isTimeBetween(
    TimeOfDay currentTime,
    TimeOfDay startTime,
    TimeOfDay endTime,
  ) {
    final currentMinutes = currentTime.hour * 60 + currentTime.minute;
    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;

    print('Current Time (minutes): $currentMinutes');
    print('Start Time (minutes): $startMinutes');
    print('End Time (minutes): $endMinutes');

    return currentMinutes >= startMinutes && currentMinutes < endMinutes;
  }

  String _formatTime(String? timeString) {
    if (timeString == null || timeString.isEmpty) return '';
    try {
      final inputFormat = DateFormat("HH:mm:ss");
      final dateTime = inputFormat.parse(timeString);
      final outputFormat = DateFormat("h:mm a");
      return outputFormat.format(dateTime);
    } catch (e) {
      print('Error formatting time: $timeString - $e');
      return timeString; // Return original string if parsing fails
    }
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
                    'https://images.unsplash.com/photo-1511578314322-379afb476865?q=80&w=2062&auto=format&fit:crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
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
              icon: Icons.article,
              label: 'Blogs',
              route: '/blogs',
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
              decoration: BoxDecoration(
                color: Colors.black.withAlpha((255 * 0.5).round()),
              ),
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
