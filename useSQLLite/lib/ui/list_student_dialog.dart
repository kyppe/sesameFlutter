import 'package:flutter/material.dart';
import '../models/list_etudiants.dart';
import '../util/dbuse.dart';

class ListStudentDialog {
  final txtNom = TextEditingController();
  final txtPrenom = TextEditingController();
  final txtdatNais = TextEditingController();

  Widget buildAlert(
      BuildContext context, ListEtudiants student, bool isNew) {
    dbuse helper = dbuse();
    helper.openDb();

    if (!isNew) {
      txtNom.text = student.nom;
      txtPrenom.text = student.prenom;
      txtdatNais.text = student.datNais;
    } else {
      txtNom.clear();
      txtPrenom.clear();
      txtdatNais.clear();
    }

    return AlertDialog(
      title: Text((isNew) ? 'New Student' : 'Edit Student'),
      content: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            TextField(
              controller: txtNom,
              decoration:
                  const InputDecoration(hintText: 'Last Name'),
            ),
            TextField(
              controller: txtPrenom,
              decoration:
                  const InputDecoration(hintText: 'First Name'),
            ),
            TextField(
              controller: txtdatNais,
              decoration:
                  const InputDecoration(hintText: 'Date of Birth (dd-MM-yyyy)'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0)),
              ),
              child: const Text('Save Student'),
              onPressed: () async {
                student.nom = txtNom.text;
                student.prenom = txtPrenom.text;
                student.datNais = txtdatNais.text;
                await helper.insertEtudiants(student);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
