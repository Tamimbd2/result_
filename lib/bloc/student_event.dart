// lib/bloc/student_event.dart

import 'package:equatable/equatable.dart';

abstract class StudentEvent extends Equatable {
  const StudentEvent();

  @override
  List<Object> get props => [];
}

class FetchStudents extends StudentEvent {}