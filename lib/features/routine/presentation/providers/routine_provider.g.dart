// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchCoursesHash() => r'5d0cf0f07c031f6c33af1bb59efe370a79e763aa';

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
String _$addedCoursesHash() => r'662c9777b6f6eb22ae19dcd49c36115d5b9c4e40';

/// See also [AddedCourses].
@ProviderFor(AddedCourses)
final addedCoursesProvider =
    AutoDisposeAsyncNotifierProvider<AddedCourses, List<Course>>.internal(
      AddedCourses.new,
      name: r'addedCoursesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$addedCoursesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AddedCourses = AutoDisposeAsyncNotifier<List<Course>>;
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
