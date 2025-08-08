// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchCoursesHash() => r'4877e3ebe890a8a583acc98f8b093c0127031a00';

/// See also [fetchCourses].
@ProviderFor(fetchCourses)
final fetchCoursesProvider = AutoDisposeFutureProvider<List<Course>>.internal(
  fetchCourses,
  name: r'fetchCoursesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fetchCoursesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FetchCoursesRef = AutoDisposeFutureProviderRef<List<Course>>;
String _$addedCoursesHash() => r'6a7ddfa58f4b4398684d1dcdc3c5121ab8d3939d';

/// See also [AddedCourses].
@ProviderFor(AddedCourses)
final addedCoursesProvider =
    AutoDisposeNotifierProvider<AddedCourses, List<Course>>.internal(
      AddedCourses.new,
      name: r'addedCoursesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$addedCoursesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AddedCourses = AutoDisposeNotifier<List<Course>>;
String _$searchQueryHash() => r'ed7f243b08e294b7bf1cc88163fdfccd86c954e5';

/// See also [SearchQuery].
@ProviderFor(SearchQuery)
final searchQueryProvider =
    AutoDisposeNotifierProvider<SearchQuery, String>.internal(
      SearchQuery.new,
      name: r'searchQueryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$searchQueryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SearchQuery = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
