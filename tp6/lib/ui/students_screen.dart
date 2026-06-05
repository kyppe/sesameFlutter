import 'package:flutter/material.dart';
import '../models/classe.dart';
import '../models/etudiant.dart';
import '../services/api_service.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({Key? key}) : super(key: key);

  @override
  _StudentsScreenState createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  final ApiService _apiService = ApiService();
  List<Classe> classes = [];
  Classe? selectedClass;
  List<Etudiant> students = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    List<Classe> loadedClasses = await _apiService.getClasses();
    List<Etudiant> loadedStudents = await _apiService.getStudents();
    if (mounted) {
      setState(() {
        classes = loadedClasses;
        students = loadedStudents;
        if (classes.isNotEmpty) {
          selectedClass = classes.first;
        }
        isLoading = false;
      });
    }
  }

  List<Etudiant> get filteredStudents {
    if (selectedClass == null) return [];
    return students.where((s) => s.codClass == selectedClass!.codClass).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Students'),
        backgroundColor: Colors.deepPurple,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  child: DropdownButton<Classe>(
                    isExpanded: true,
                    value: selectedClass,
                    hint: const Text("Select a class"),
                    items: classes.map((Classe classe) {
                      return DropdownMenuItem<Classe>(
                        value: classe,
                        child: Text(classe.nomClass ?? ''),
                      );
                    }).toList(),
                    onChanged: (Classe? newValue) {
                      setState(() {
                        selectedClass = newValue;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredStudents.length,
                    itemBuilder: (context, index) {
                      Etudiant student = filteredStudents[index];
                      return ListTile(
                        leading: const Icon(Icons.person),
                        title: Text('${student.nom} ${student.prenom}'),
                        subtitle: Text('DOB: ${student.datNais}'),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
