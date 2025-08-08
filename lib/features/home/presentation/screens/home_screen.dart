import 'dart:math' as math;

import 'package:bucc_app/features/home/presentation/widgets/greeting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../auth/presentation/providers/user_provider.dart';
import 'package:bucc_app/features/routine/domain/entities/course_model.dart';
import 'package:bucc_app/features/routine/presentation/providers/routine_provider.dart';

final List<Map<String, String>> events = [
  {
    'imageUrl':
        'https://www.bracucc.org/_next/image?url=%2F_next%2Fstatic%2Fmedia%2Fbucc-event4.d52e0af5.jpg&w=1920&q=75',
    'title': 'Upcoming Event',
    'eventName': 'Tech Fest 2025',
    'location': 'Online',
    'time': 'Tomorrow',
  },
  {
    'imageUrl':
        'https://www.bracucc.org/_next/image?url=%2F_next%2Fstatic%2Fmedia%2Fbucc-event5.4ee80fb1.jpg&w=1920&q=75',
    'title': 'Upcoming Event',
    'eventName': 'Hackathon',
    'location': 'Campus',
    'time': 'Next Week',
  },
  {
    'imageUrl':
        'https://www.bracucc.org/_next/image?url=%2F_next%2Fstatic%2Fmedia%2Fbucc-event3.a96e7fbd.jpg&w=1920&q=75',
    'title': 'Upcoming Event',
    'eventName': 'AI & ML Workshop',
    'location': 'BRACU Auditorium',
    'time': 'August 15',
  },
  {
    'imageUrl':
        'https://www.bracucc.org/_next/image?url=%2F_next%2Fstatic%2Fmedia%2Fbucc-event2.40739ef0.jpg&w=1920&q=75',
    'title': 'Upcoming Event',
    'eventName': 'UI/UX Design Bootcamp',
    'location': 'Online',
    'time': 'August 20',
  },
  {
    'imageUrl':
        'https://www.bracucc.org/_next/image?url=%2F_next%2Fstatic%2Fmedia%2Fbucc-event1.71674c18.jpg&w=1920&q=75',
    'title': 'Upcoming Event',
    'eventName': 'Cyber Security Summit',
    'location': 'Campus',
    'time': 'September 5',
  },
];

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
                GreetingWithQuote(
                  userName: user?.name,
                  avatarUrl:
                      user?.profileImage ??
                      'https://static.vecteezy.com/system/resources/previews/005/544/718/non_2x/profile-icon-design-free-vector.jpg',
                ),
                const SizedBox(height: 20),
                _buildOngoingClassCard(ref),
                const SizedBox(height: 20),
                _buildOngoingEventCard(context),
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

  Widget _buildGreetingSection(
    BuildContext context,
    String? userName,
    String? avatarUrl,
  ) {
    final now = DateTime.now();
    String greeting;

    if (now.hour >= 5 && now.hour < 12) {
      greeting = 'Good Morning';
    } else if (now.hour >= 12 && now.hour < 17) {
      greeting = 'Good Afternoon';
    } else if (now.hour >= 17 && now.hour < 21) {
      greeting = 'Good Evening';
    } else {
      greeting = 'Good Night';
    }

    // Example quote and author
    const quote = "The only way to do great work is to love what you do.";
    const author = "Steve Jobs";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '$greeting, ${userName ?? ''}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            CircleAvatar(
              radius: 24,
              backgroundImage: avatarUrl != null
                  ? NetworkImage(avatarUrl)
                  : null,
              child: avatarUrl == null
                  ? const Icon(Icons.person, size: 30)
                  : null,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
          color: Colors.blue.shade50,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '“$quote”',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.blue.shade900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '- $author',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOngoingClassCard(WidgetRef ref) {
    final addedCoursesAsyncValue = ref.watch(addedCoursesProvider);

    return addedCoursesAsyncValue.when(
      data: (addedCourses) {
        final now = DateTime.now();
        final currentDay = _getDayName(now.weekday);

        Course? ongoingCourse;
        String? ongoingRoom;
        String? ongoingTime;

        for (var course in addedCourses) {
          final classSchedules = course.sectionSchedule?.classSchedules ?? [];
          final labSchedules = course.labSchedules ?? [];

          for (var schedule in classSchedules) {
            if (schedule.day?.toLowerCase() == currentDay.toLowerCase()) {
              final startTimeOfDay = _parseAmPmTime(schedule.startTime ?? '');
              final endTimeOfDay = _parseAmPmTime(schedule.endTime ?? '');

              final startDateTime = DateTime(
                now.year,
                now.month,
                now.day,
                startTimeOfDay.hour,
                startTimeOfDay.minute,
              );
              final endDateTime = DateTime(
                now.year,
                now.month,
                now.day,
                endTimeOfDay.hour,
                endTimeOfDay.minute,
              );

              if (_isTimeBetween(now, startDateTime, endDateTime)) {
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
              final startTimeOfDay = _parseAmPmTime(schedule.startTime ?? '');
              final endTimeOfDay = _parseAmPmTime(schedule.endTime ?? '');

              final startDateTime = DateTime(
                now.year,
                now.month,
                now.day,
                startTimeOfDay.hour,
                startTimeOfDay.minute,
              );
              final endDateTime = DateTime(
                now.year,
                now.month,
                now.day,
                endTimeOfDay.hour,
                endTimeOfDay.minute,
              );

              if (_isTimeBetween(now, startDateTime, endDateTime)) {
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
            isOngoingClass: true,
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
      final format = DateFormat("HH:mm:ss");
      final dateTime = format.parse(timeString);
      return TimeOfDay.fromDateTime(dateTime);
    } catch (e) {
      return const TimeOfDay(hour: 0, minute: 0);
    }
  }

  bool _isTimeBetween(
    DateTime currentTime,
    DateTime startTime,
    DateTime endTime,
  ) {
    return currentTime.isAfter(startTime) && currentTime.isBefore(endTime);
  }

  String _formatTime(String? timeString) {
    if (timeString == null || timeString.isEmpty) return '';
    try {
      final inputFormat = DateFormat("HH:mm:ss");
      final dateTime = inputFormat.parse(timeString);
      final outputFormat = DateFormat("h:mm a");
      return outputFormat.format(dateTime);
    } catch (e) {
      return timeString; // Return original string if parsing fails
    }
  }

  Widget _buildOngoingEventCard(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // Make card width 85% of screen width, max 400, min 280
    final cardWidth = math
        .min(math.max(screenWidth * 0.85, 280), 400)
        .toDouble();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      width: cardWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Background image
            SizedBox(
              height: 220,
              width: cardWidth,
              child: Image.network(
                'https://images.unsplash.com/photo-1523240795612-9a054b0db644?q=80&w=2070&auto=format&fit=crop',
                fit: BoxFit.cover,
              ),
            ),

            // Dark gradient overlay
            Container(
              height: 220,
              width: cardWidth,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.25),
                    Colors.black.withOpacity(0.7),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),

            // Content
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LIVE NOW badge top-left
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.redAccent.withOpacity(0.6),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Text(
                        'LIVE NOW',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Text info
                    Text(
                      'Ongoing Event',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Flutter Workshop',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: Colors.white70,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Room 301',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 20),

                        Flexible(
                          child: Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                color: Colors.white70,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  '10:00 AM - 12:00 PM',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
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
            itemCount: events.length,
            itemBuilder: (context, index) {
              return _buildBannerCard(
                imageUrl: events[index]['imageUrl'],
                title: events[index]['title'] ?? '',
                eventName: events[index]['eventName'] ?? '',
                location: events[index]['location'] ?? '',
                time: events[index]['time'] ?? '',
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
              imagePath: 'assets/icons/robot.png',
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
              imagePath: 'assets/icons/treasure.png',
              label: 'Resources',
              route: '/resources',
            ),
            _buildToolItem(
              context,
              imagePath: 'assets/icons/training.png',
              label: 'Workshops',
              route: '/workshops',
            ),
            _buildToolItem(
              context,
              imagePath: 'assets/icons/wallet.png',
              label: 'Cards',
              route: '/cards',
            ),
            _buildToolItem(
              context,
              imagePath: 'assets/icons/routine.png',
              label: 'Routine',
              route: '/routine',
            ),
            _buildToolItem(
              context,
              imagePath: 'assets/icons/roll-call.png',
              label: 'Attendance',
              route: '/attendance',
            ),
            _buildToolItem(
              context,
              imagePath: 'assets/icons/blog.png',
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
    IconData? icon,
    String? imagePath,
    required String label,
    required String route,
  }) {
    return InkWell(
      onTap: () => context.push(route),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null)
            Icon(icon, size: 50)
          else if (imagePath != null)
            Image.asset(imagePath, width: 50, height: 50),
          const SizedBox(height: 5),
          Text(label),
        ],
      ),
    );
  }

  Widget _buildBannerCard({
    String? imageUrl,
    required String title,
    required String eventName,
    required String location,
    required String time,
    bool isOngoingClass = false,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: isOngoingClass ? 8.0 : 2.0, // Add elevation for glowing effect
      shadowColor: isOngoingClass
          ? Colors.blueAccent.withOpacity(0.6)
          : null, // Glowing color
      child: SizedBox(
        height: 200,
        width: 300,
        child: Stack(
          children: [
            if (isOngoingClass)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              )
            else if (imageUrl != null)
              Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withAlpha((255 * 0.5).round()),
                borderRadius: BorderRadius.circular(10),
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
              'https://images.unsplash.com/photo-1754079133236-8aa9510adc35?q=80&w=870&auto=format&fit:crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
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
