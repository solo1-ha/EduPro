import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/teacher_model.dart';

part 'teacher_remote_data_source.g.dart';

@riverpod
TeacherRemoteDataSource teacherRemoteDataSource(
  TeacherRemoteDataSourceRef ref,
) {
  return TeacherRemoteDataSource(Supabase.instance.client);
}

class TeacherRemoteDataSource {
  final SupabaseClient _client;

  TeacherRemoteDataSource(this._client);

  Future<List<TeacherModel>> getTeachers() async {
    final response = await _client.from('teachers_profiles').select();
    return (response as List)
        .map((json) => TeacherModel.fromJson(json))
        .toList();
  }

  Future<TeacherModel> getTeacherById(String id) async {
    final response = await _client
        .from('teachers_profiles')
        .select()
        .eq('id', id)
        .single();
    return TeacherModel.fromJson(response);
  }
}
