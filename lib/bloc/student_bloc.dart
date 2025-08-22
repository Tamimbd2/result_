// lib/bloc/student_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repository/student_repository.dart';
import 'student_event.dart';
import 'student_state.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  final StudentRepository _repository;

  StudentBloc(this._repository) : super(StudentInitial()) {
    on<FetchStudents>(_onFetchStudents);
  }

  void _onFetchStudents(FetchStudents event, Emitter<StudentState> emit) async {
    emit(StudentLoading());
    try {
      // <-- এখানে update করা হলো
      final students = await _repository.fetchAllStudents();
      emit(StudentLoaded(students));
    } catch (e) {
      emit(StudentError(e.toString()));
    }
  }
}
