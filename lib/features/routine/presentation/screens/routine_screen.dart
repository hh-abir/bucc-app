import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/routine_provider.dart';
import '../../domain/entities/course_model.dart';

class RoutineScreen extends ConsumerWidget {
  const RoutineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsyncValue = ref.watch(fetchCoursesProvider);
    final addedCoursesAsyncValue = ref.watch(addedCoursesProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Routine'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () async {
              await ref.read(addedCoursesProvider.notifier).saveCourses();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Courses saved!')),
                );
              }
            },
          ),
        ],
      ),
      body: coursesAsyncValue.when(
        data: (courses) {
          final filteredCourses = courses
              .where(
                (course) => course.courseCode.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
              )
              .toList()
              ..sort((a, b) => a.sectionName.compareTo(b.sectionName));

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Search Courses',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (query) => ref
                        .read(searchQueryProvider.notifier)
                        .setSearchQuery(query),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Available Courses',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: filteredCourses.length,
                      itemBuilder: (context, index) {
                        final course = filteredCourses[index];
                        return ListTile(
                          title: Text(course.courseCode),
                          subtitle: Text(course.sectionName),
                          onTap: () => _showCourseDetails(context, ref, course),
                        );
                      },
                    ),
                  ),
                  const Divider(),
                  const Text(
                    'Added Courses',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  addedCoursesAsyncValue.when(
                    data: (addedCourses) => ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: addedCourses.length,
                      itemBuilder: (context, index) {
                        final course = addedCourses[index];
                        return ListTile(
                          title: Text(course.courseCode),
                          subtitle: Text(course.sectionName),
                          trailing: IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => ref
                                .read(addedCoursesProvider.notifier)
                                .removeCourse(course),
                          ),
                        );
                      },
                    ),
                    loading: () => const CircularProgressIndicator(),
                    error: (err, stack) => Text('Error: $err'),
                  ),
                  const Divider(),
                  const Text(
                    'Class Timetable',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  addedCoursesAsyncValue.when(
                    data: (addedCourses) => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: _buildClassTimetable(addedCourses),
                    ),
                    loading: () => const CircularProgressIndicator(),
                    error: (err, stack) => Text('Error: $err'),
                  ),
                  const Divider(),
                  const Text(
                    'Exam Timetable',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  addedCoursesAsyncValue.when(
                    data: (addedCourses) => _buildExamTimetable(addedCourses),
                    loading: () => const CircularProgressIndicator(),
                    error: (err, stack) => Text('Error: $err'),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  void _showCourseDetails(BuildContext context, WidgetRef ref, Course course) {
    final classSchedules = course.sectionSchedule?.classSchedules ?? [];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(course.courseCode),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Section: ${course.sectionName}'),
              Text('Faculty: ${course.faculties ?? 'N/A'}'),
              const Text('Class Schedule:'),
              ...classSchedules.map(
                (s) => Text(
                  '  ${s.day ?? ''}: ${s.startTime ?? ''} - ${s.endTime ?? ''}',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(addedCoursesProvider.notifier).addCourse(course);
              Navigator.of(context).pop();
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Course added')));
              }
            },
            child: const Text('Add Course'),
          ),
        ],
      ),
    );
  }

  Widget _buildClassTimetable(List<Course> courses) {
    final days = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
    ];
    final timeSlots = [
      '8:00 AM - 9:20 AM',
      '9:30 AM - 10:50 AM',
      '11:00 AM - 12:20 PM',
      '12:30 PM - 1:50 PM',
      '2:00 PM - 3:20 PM',
      '3:30 PM - 4:50 PM',
      '5:00 PM - 6:20 PM',
    ];

    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: IntrinsicColumnWidth(),
        1: FixedColumnWidth(150.0),
        2: FixedColumnWidth(150.0),
        3: FixedColumnWidth(150.0),
        4: FixedColumnWidth(150.0),
        5: FixedColumnWidth(150.0),
        6: FixedColumnWidth(150.0),
        7: FixedColumnWidth(150.0),
      },
      children: [
        TableRow(
          children: [
            const Text(''),
            ...days.map((day) => Text(day, textAlign: TextAlign.center)),
          ],
        ),
        ...timeSlots.map((time) {
          return TableRow(
            children: [
              Text(time),
              ...days.map((day) => _buildTimetableCell(courses, day, time)),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildTimetableCell(
    List<Course> courses,
    String day,
    String timeSlot,
  ) {
    final conflictingCourses = courses.where((course) {
      final classSchedules = course.sectionSchedule?.classSchedules ?? [];
      final labSchedules = course.labSchedules ?? [];

      final hasClass = classSchedules.any((schedule) {
        return (schedule.day?.toUpperCase() == day.toUpperCase()) &&
            _isTimeOverlap(schedule.startTime, schedule.endTime, timeSlot);
      });

      final hasLab = labSchedules.any((schedule) {
        return (schedule.day?.toUpperCase() == day.toUpperCase()) &&
            _isTimeOverlap(schedule.startTime, schedule.endTime, timeSlot);
      });

      return hasClass || hasLab;
    }).toList();

    if (conflictingCourses.isEmpty) {
      return Container();
    }

    return Container(
      color: conflictingCourses.length > 1 ? Colors.red.withAlpha((255 * 0.5).round()) : null,
      child: Text(
        conflictingCourses
            .map((c) {
              final isLab =
                  c.labSchedules?.any(
                    (s) =>
                        (s.day?.toUpperCase() == day.toUpperCase()) &&
                        _isTimeOverlap(s.startTime, s.endTime, timeSlot),
                  ) ??
                  false;
              final room = isLab ? c.labRoomName : c.roomName;
              return '${c.courseCode}\n${c.sectionName}\n(${room ?? 'N/A'})';
            })
            .join('\n'),
        textAlign: TextAlign.center,
      ),
    );
  }

  bool _isTimeOverlap(String? startTime, String? endTime, String timeSlot) {
    if (startTime == null || endTime == null) return false;

    try {
      final courseStart = TimeOfDay(
        hour: int.parse(startTime.split(':')[0]),
        minute: int.parse(startTime.split(':')[1]),
      );
      final courseEnd = TimeOfDay(
        hour: int.parse(endTime.split(':')[0]),
        minute: int.parse(endTime.split(':')[1]),
      );

      final slotParts = timeSlot.split(' - ');
      final slotStart = _parseAmPmTime(slotParts[0]);
      final slotEnd = _parseAmPmTime(slotParts[1]);

      final courseStartMinutes = courseStart.hour * 60 + courseStart.minute;
      final courseEndMinutes = courseEnd.hour * 60 + courseEnd.minute;
      final slotStartMinutes = slotStart.hour * 60 + slotStart.minute;
      final slotEndMinutes = slotEnd.hour * 60 + slotEnd.minute;

      return (courseStartMinutes < slotEndMinutes) &&
          (courseEndMinutes > slotStartMinutes);
    } catch (e) {
      return false;
    }
  }

  TimeOfDay _parseAmPmTime(String time) {
    final parts = time.split(' ');
    final timeParts = parts[0].split(':');
    int hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    final isPM = parts[1].toUpperCase() == 'PM';

    if (isPM && hour < 12) {
      hour += 12;
    } else if (!isPM && hour == 12) {
      hour = 0;
    }
    return TimeOfDay(hour: hour, minute: minute);
  }

  Widget _buildExamTimetable(List<Course> courses) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: DataTable(
          dataRowMinHeight: 60.0,
          dataRowMaxHeight: 80.0,
          columns: const [
            DataColumn(label: Text('Course')),
            DataColumn(label: Text('Midterm')),
            DataColumn(label: Text('Final')),
          ],
          rows: courses.map((course) {
            final midExamDate = _formatDate(course.sectionSchedule?.midExamDate);
            final midExamTime = _formatTimeRange(course.sectionSchedule?.midExamStartTime, course.sectionSchedule?.midExamEndTime);
            final finalExamDate = _formatDate(course.sectionSchedule?.finalExamDate);
            final finalExamTime = _formatTimeRange(course.sectionSchedule?.finalExamStartTime, course.sectionSchedule?.finalExamEndTime);

            return DataRow(
              cells: [
                DataCell(Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text('${course.courseCode}-${course.sectionName}'),
                )),
                DataCell(Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text('$midExamDate\n$midExamTime'),
                )),
                DataCell(Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text('$finalExamDate\n$finalExamTime'),
                )),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return dateString; // Return original string if parsing fails
    }
  }

  String _formatTimeRange(String? startTime, String? endTime) {
    if (startTime == null || endTime == null) return 'N/A';
    return '${_formatTime(startTime)} - ${_formatTime(endTime)}';
  }

  String _formatTime(String? timeString) {
    if (timeString == null) return '';
    try {
      final time = TimeOfDay(hour: int.parse(timeString.split(':')[0]), minute: int.parse(timeString.split(':')[1]));
      final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
      final minute = time.minute.toString().padLeft(2, '0');
      final period = time.period == DayPeriod.am ? 'AM' : 'PM';
      return '$hour:$minute $period';
    } catch (e) {
      return timeString; // Return original string if parsing fails
    }
  }
}
