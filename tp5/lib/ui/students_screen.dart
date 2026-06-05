import 'package:flutter/material.dart';
import 'list_student_dialog.dart';
import '../models/list_etudiants.dart';
import '../models/scol_list.dart';
import '../util/dbuse.dart';

class StudentsScreen extends StatefulWidget {
  final ScolList scolList;
  const StudentsScreen(this.scolList, {Key? key}) : super(key: key);
  @override
  _StudentsScreenState createState() => _StudentsScreenState(this.scolList);
}

class _StudentsScreenState extends State<StudentsScreen> {
  final ScolList scolList;
  _StudentsScreenState(this.scolList);
  late dbuse helper;
  List<ListEtudiants> students = [];

  @override
  void initState() {
    super.initState();
    helper = dbuse();
    showData(scolList.codClass);
  }

  Future<void> showData(int idList) async {
    await helper.openDb();
    List<ListEtudiants> dbStudents = await helper.getEtudiants(idList);
    setState(() {
      students = dbStudents;
    });
  }

  @override
  Widget build(BuildContext context) {
    ListStudentDialog dialog = ListStudentDialog();
    return Scaffold(
      appBar: AppBar(
        title: Text(scolList.nomClass),
      ),
      body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (BuildContext context, int index) {
            return Dismissible(
              key: Key(students[index].id.toString()),
              onDismissed: (direction) {
                String strName = students[index].nom;
                helper.deleteStudent(students[index]);
                setState(() {
                  students.removeAt(index);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("$strName deleted")));
              },
              child: ListTile(
                title: Text(students[index].nom),
                subtitle: Text(
                    'Prenom: ${students[index].prenom} - Date Nais: ${students[index].datNais}'),
                onTap: () {},
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) => dialog.buildAlert(
                          context, students[index], false),
                    ).then((_) => showData(scolList.codClass));
                  },
                ),
              ),
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) => dialog.buildAlert(
                context, ListEtudiants(0, scolList.codClass, '', '', ''), true),
          ).then((_) => showData(scolList.codClass)); // Refresh data after dialog closes
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.pink,
      ),
    );
  }
}
