import 'package:bucc_app/features/routine/domain/entities/course_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bucc_app/core/data/services/shared_preferences_service.dart';


part 'routine_provider.g.dart';

@riverpod
Future<List<Course>> fetchCourses(Ref ref) async {
  final dio = Dio();
  
  final response = await dio.get('https://usis-cdn.eniamza.com/connect.json');
  
  final courses = (response.data as List)
      .map((e) => Course.fromJson(e))
      .toList();
  return courses;
}

@riverpod
class AddedCourses extends _$AddedCourses {
  @override
  Future<List<Course>> build() async {
    return await SharedPreferencesService().getAddedCourses();
  }

  void addCourse(Course course) {
    state = AsyncValue.data([...state.value!, course]);
  }

  void removeCourse(Course course) {
    state = AsyncValue.data(state.value!.where((c) => c.sectionId != course.sectionId).toList());
  }

  Future<void> saveCourses() async {
    await SharedPreferencesService().saveAddedCourses(state.value!);
  }
}

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void setSearchQuery(String query) {
    state = query;
  }
}
