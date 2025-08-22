import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/student_bloc.dart';
import '../bloc/student_event.dart';
import '../bloc/student_state.dart';
import '../data/model/student.dart';

class StudentResultPage extends StatelessWidget {
  const StudentResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Combine Result'),
        centerTitle: true,
      ),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, state) {
          if (state is StudentLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is StudentLoaded) {
            if (state.students.isEmpty) {
              return const Center(child: Text('No student data found.'));
            }

            // Sort by total marks descending and assign merit
            final students = List<Student>.from(state.students);
            students.sort((a, b) => b.totalMarks.compareTo(a.totalMarks));
            for (int i = 0; i < students.length; i++) {
              students[i].merit = i + 1;
            }

            // Determine max number of exams for column generation
            int maxExams = students.map((s) => s.exams.length).fold(0, (prev, e) => e > prev ? e : prev);

            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: DataTable(
                  columnSpacing: 20,
                  dataRowHeight: 60,
                  columns: _buildColumns(maxExams),
                  rows: _buildRows(students, maxExams),
                ),
              ),
            );
          }
          if (state is StudentError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Press the refresh button to load data.'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<StudentBloc>().add(FetchStudents());
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }

  List<DataColumn> _buildColumns(int maxExams) {
    List<DataColumn> columns = [
      const DataColumn(label: Text('#')),
      const DataColumn(label: Text('STUDENT NAME')),
      const DataColumn(label: Text('SCHOOL')),
    ];

    for (int i = 0; i < maxExams; i++) {
      columns.add(DataColumn(label: Text('EXAM-${i + 1}\nMCQ | CQ | Written | Total')));
    }

    columns.add(const DataColumn(label: Text('TOTAL')));
    columns.add(const DataColumn(label: Text('MERIT')));

    return columns;
  }

  List<DataRow> _buildRows(List<Student> students, int maxExams) {
    return students.asMap().entries.map((entry) {
      final student = entry.value;
      List<DataCell> cells = [
        DataCell(Text('${entry.key + 1}')),
        DataCell(Text(student.name)),
        DataCell(Text(student.school)),
      ];

      for (int i = 0; i < maxExams; i++) {
        if (i < student.exams.length) {
          final exam = student.exams[i];
          cells.add(DataCell(Text('${exam.mcqMarks} | ${exam.cqMarks} | ${exam.writtenMarks} | ${exam.totalMarks}')));
        } else {
          cells.add(const DataCell(Text('-')));
        }
      }

      cells.add(DataCell(Text('${student.totalMarks}')));
      cells.add(DataCell(Text('${student.merit}')));

      return DataRow(cells: cells);
    }).toList();
  }
}
