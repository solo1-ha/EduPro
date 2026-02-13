import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/teacher_entity.dart';
import 'teachers_controller.dart';

class TeacherFilters {
  final String searchQuery;
  final String? subject;
  final String? city;
  final int? maxPrice;

  const TeacherFilters({
    this.searchQuery = '',
    this.subject,
    this.city,
    this.maxPrice,
  });

  TeacherFilters copyWith({
    String? searchQuery,
    String? subject,
    String? city,
    int? maxPrice,
    bool clearSubject = false,
    bool clearCity = false,
    bool clearMaxPrice = false,
  }) {
    return TeacherFilters(
      searchQuery: searchQuery ?? this.searchQuery,
      subject: clearSubject ? null : (subject ?? this.subject),
      city: clearCity ? null : (city ?? this.city),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
    );
  }
}

final teacherFiltersProvider =
    StateNotifierProvider<TeacherFiltersNotifier, TeacherFilters>(
  (ref) => TeacherFiltersNotifier(),
);

class TeacherFiltersNotifier extends StateNotifier<TeacherFilters> {
  TeacherFiltersNotifier() : super(const TeacherFilters());

  void setSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setSubject(String? subject) {
    state = state.copyWith(subject: subject, clearSubject: subject == null);
  }

  void setCity(String? city) {
    state = state.copyWith(city: city, clearCity: city == null);
  }

  void setMaxPrice(int? maxPrice) {
    state = state.copyWith(maxPrice: maxPrice, clearMaxPrice: maxPrice == null);
  }

  void clear() {
    state = const TeacherFilters();
  }
}

/// Liste des enseignants filtrée (dépend de teachersController + teacherFilters).
final filteredTeachersProvider = Provider<AsyncValue<List<TeacherEntity>>>((ref) {
  final teachersAsync = ref.watch(teachersControllerProvider);
  final filters = ref.watch(teacherFiltersProvider);
  return teachersAsync.whenData((list) {
    var result = list;
    if (filters.searchQuery.isNotEmpty) {
      final q = filters.searchQuery.toLowerCase();
      result = result.where((t) {
        return t.fullName.toLowerCase().contains(q) ||
            t.bio.toLowerCase().contains(q) ||
            t.subjects.any((s) => s.toLowerCase().contains(q)) ||
            t.location.toLowerCase().contains(q);
      }).toList();
    }
    if (filters.subject != null && filters.subject!.isNotEmpty) {
      result = result
          .where((t) => t.subjects
              .any((s) => s.toLowerCase() == filters.subject!.toLowerCase()))
          .toList();
    }
    if (filters.city != null && filters.city!.isNotEmpty) {
      result = result
          .where((t) =>
              t.location.toLowerCase().contains(filters.city!.toLowerCase()))
          .toList();
    }
    if (filters.maxPrice != null) {
      result =
          result.where((t) => t.hourlyRate <= filters.maxPrice!).toList();
    }
    return result;
  });
});
