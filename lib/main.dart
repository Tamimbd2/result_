// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/student_bloc.dart';
import 'bloc/student_event.dart';
import 'data/repository/student_repository.dart';
import 'presentation/student_result_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Results BLoC',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: RepositoryProvider(
        create: (context) => StudentRepository(),
        child: BlocProvider(
          create: (context) => StudentBloc(
            context.read<StudentRepository>(),
          )..add(FetchStudents()),
          child: const StudentResultPage(),
        ),
      ),
    );
  }
}