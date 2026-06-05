import 'package:flutter/material.dart';
import 'list_student_dialog.dart';
import '../models/list_etudiants.dart';
import '../models/scol_list.dart';
import '../util/dbuse.dart';

class StudentsScreen extends StatefulWidget {
  final ScolList scolList;
  const StudentsScreen(this.scolList, {Key? key}) : super(key: key);

  @override
  _StudentsScreenState createState() =>
      _StudentsScreenState(scolList);
}

class _StudentsScreenState extends State<StudentsScreen> {
  final ScolList scolList;
  _StudentsScreenState(this.scolList);

  dbuse helper = dbuse();
  List<ListEtudiants>? students;

  @override
  Widget build(BuildContext context) {
    helper = dbuse();
    final ListStudentDialog dialog = ListStudentDialog();
    showData(scolList.codClass);

    return Scaffold(
      appBar: AppBar(
        title: Text(scolList.nomClass),
      ),
      body: ListView.builder(
        itemCount: (students != null) ? students!.length : 0,
        itemBuilder: (BuildContext context, int index) {
          return Dismissible(
            key: Key(students![index].nom + students![index].id.toString()),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              String strName = students![index].nom;
              helper.deleteStudent(students![index]);
              setState(() {
                students!.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$strName deleted')));
            },
            child: ListTile(
              title: Text(students![index].nom),
              subtitle: Text(
                  'Prenom: ${students![index].prenom} - Date Nais: ${students![index].datNais}'),
              onTap: () {},
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) =>
                        dialog.buildAlert(context, students![index], false),
                  ).then((_) => showData(scolList.codClass));
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) => dialog.buildAlert(
              context,
              ListEtudiants(0, scolList.codClass, '', '', ''),
              true,
            ),
          ).then((_) => showData(scolList.codClass));
        },
      ),
    );
  }

  Future<void> showData(int idList) async {
    await helper.openDb();
    List<ListEtudiants> loaded = await helper.getEtudiants(idList);
    setState(() {
      students = loaded;
    });
  }
}
