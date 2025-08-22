import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/student.dart';

class StudentRepository {
  final String apiUrl = 'https://app.proximaedutech.com/v1/student/326/results';

  Future<List<Student>> fetchAllStudents() async {
    List<Student> allStudents = [];
    int currentPage = 1;
    int lastPage = 1;

    do {
      final response = await http.get(Uri.parse('$apiUrl?per_page=100&page=$currentPage'));

      if (response.statusCode != 200) {
        throw Exception('Failed to load data');
      }

      final Map<String, dynamic> jsonResponse = json.decode(response.body);

      if (jsonResponse['data'] == null || jsonResponse['data']['results'] == null) break;

      final results = jsonResponse['data']['results'] as Map<String, dynamic>;
      final List<dynamic> studentsList = results.values.expand((e) => e is List ? e : []).toList();

      allStudents.addAll(
        studentsList.map((json) => Student.fromJson(json as Map<String, dynamic>)),
      );

      if (jsonResponse['meta'] != null && jsonResponse['meta']['last_page'] != null) {
        lastPage = jsonResponse['meta']['last_page'] as int;
      } else {
        lastPage = 1;
      }

      currentPage++;
    } while (currentPage <= lastPage);

    return allStudents;
  }
}
