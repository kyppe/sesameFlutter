import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/classe.dart';
import '../models/etudiant.dart';
import '../models/formation.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8081';

  Future<User?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return User.fromMap(jsonDecode(response.body));
    }
    return null;
  }

  Future<User?> register(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return User.fromMap(jsonDecode(response.body));
    }
    return null;
  }

  Future<List<Classe>> getClasses() async {
    final response = await http.get(Uri.parse('$baseUrl/classes'));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => Classe.fromMap(item)).toList();
    }
    return [];
  }

  Future<List<Etudiant>> getStudents() async {
    final response = await http.get(Uri.parse('$baseUrl/etudiants'));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => Etudiant.fromMap(item)).toList();
    }
    return [];
  }
}
