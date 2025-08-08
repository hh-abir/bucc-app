import 'package:bucc_app/features/routine/domain/entities/course_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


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
  List<Course> build() => [];

  void addCourse(Course course) {
    state = [...state, course];
  }

  void removeCourse(Course course) {
    state = state.where((c) => c.sectionId != course.sectionId).toList();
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
