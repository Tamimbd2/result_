// lib/data/model/student.dart

class Exam {
  final int id;
  final String name;
  final String subject;
  final double mcqMarks;
  final double cqMarks;
  final double writtenMarks;
  final double otherMarks;
  final double totalMarks;

  Exam({
    required this.id,
    required this.name,
    required this.subject,
    required this.mcqMarks,
    required this.cqMarks,
    required this.writtenMarks,
    required this.otherMarks,
    required this.totalMarks,
  });

  factory Exam.fromJson(Map<String, dynamic> json) {
    double parseMark(dynamic value) {
      if (value == null) return 0;
      if (value is String) return double.tryParse(value) ?? 0;
      if (value is int) return value.toDouble();
      if (value is double) return value;
      return 0;
    }

    return Exam(
      id: json['id'] ?? 0,
      name: json['exam_name'] ?? '',
      subject: json['subject_name'] ?? '',
      mcqMarks: parseMark(json['mcq_total_marks']),
      cqMarks: parseMark(json['cq_total_marks']),
      writtenMarks: parseMark(json['written_total_marks']),
      otherMarks: parseMark(json['other_total_marks']),
      totalMarks: parseMark(json['total_marks']),
    );
  }
}

class Student {
  final String studentId;
  final String name;
  final String school;
  final List<Exam> exams;
  int? merit; // Nullable রাখা হলো, পরে assign করা হবে

  Student({
    required this.studentId,
    required this.name,
    required this.school,
    required this.exams,
    this.merit,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    List<Exam> examList = [];
    if (json['exam'] != null) {
      examList.add(Exam.fromJson(json['exam']));
    } else if (json['exams'] != null && json['exams'] is List) {
      examList = (json['exams'] as List)
          .map((e) => Exam.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    return Student(
      studentId: json['student_registration_id'] ?? '',
      name: json['student_profile']?['name'] ?? 'Unknown',
      school: json['student_profile']?['school_or_collage_name'] ?? '',
      exams: examList,
    );
  }

  // Total marks of all exams
  double get totalMarks =>
      exams.fold(0, (sum, exam) => sum + exam.totalMarks);

  // Optional: copyWith (future use)
  Student copyWith({
    String? studentId,
    String? name,
    String? school,
    List<Exam>? exams,
    int? merit,
  }) {
    return Student(
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      school: school ?? this.school,
      exams: exams ?? this.exams,
      merit: merit ?? this.merit,
    );
  }
}
