import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'models/scol_list.dart';
import 'models/list_etudiants.dart';
import 'util/dbuse.dart';
import 'ui/students_screen.dart';
import 'ui/scol_list_dialog.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classes List',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ShList(),
    );
  }
}

class ShList extends StatefulWidget {
  const ShList({Key? key}) : super(key: key);

  @override
  _ShListState createState() => _ShListState();
}

class _ShListState extends State<ShList> {
  List<ScolList>? scolList;
  dbuse helper = dbuse();
  late ScolListDialog dialog;
  bool _seeded = false;

  @override
  void initState() {
    dialog = ScolListDialog();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    showData();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Classes List'),
      ),
      body: ListView.builder(
        itemCount: (scolList != null) ? scolList!.length : 0,
        itemBuilder: (BuildContext context, int index) {
          return Dismissible(
            key: Key(scolList![index].nomClass +
                scolList![index].codClass.toString()),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              String strName = scolList![index].nomClass;
              helper.deleteList(scolList![index]);
              setState(() {
                scolList!.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$strName deleted')));
            },
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          StudentsScreen(scolList![index])),
                ).then((_) => showData());
              },
              title: Text(scolList![index].nomClass),
              leading: CircleAvatar(
                child: Text(scolList![index].codClass.toString()),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) =>
                        dialog.buildDialog(context, scolList![index], false),
                  ).then((_) => showData());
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
            builder: (BuildContext context) =>
                dialog.buildDialog(context, ScolList(0, '', 0), true),
          ).then((_) => showData());
        },
      ),
    );
  }

  Future<void> showData() async {
    await helper.openDb();

    // Seed initial data only once (first run)
    if (!_seeded) {
      _seeded = true;
      final existing = await helper.getClasses();
      if (existing.isEmpty) {
        await _seedData();
      }
    }

    List<ScolList> loaded = await helper.getClasses();
    setState(() {
      scolList = loaded;
    });
  }

  Future<void> _seedData() async {
    // Insert sample classes
    ScolList list1 = ScolList(11, 'IngTA2-A', 30);
    int classId1 = await helper.insertClass(list1);

    ScolList list2 = ScolList(12, 'IngTA2-B', 26);
    int classId2 = await helper.insertClass(list2);

    ScolList list3 = ScolList(13, 'IngTA2-C', 28);
    int classId3 = await helper.insertClass(list3);

    ScolList list4 = ScolList(14, 'IngTA2-D', 22);
    await helper.insertClass(list4);

    // Format a sample date
    String dateStart = '29-04-2026';
    DateFormat inputFormat = DateFormat('dd-MM-yyyy');
    DateTime input = inputFormat.parse(dateStart);
    String datee = DateFormat('dd-MM-yyyy').format(input);

    // Insert sample students
    ListEtudiants etud =
        ListEtudiants(1, classId1, 'Ali', 'Ben Mohamed', datee);
    int etudId1 = await helper.insertEtudiants(etud);
    print('classe Id: $classId1');
    print('etudiant Id: $etudId1');

    etud = ListEtudiants(2, classId2, 'Salah', 'Ben Salah', datee);
    await helper.insertEtudiants(etud);

    etud = ListEtudiants(3, classId2, 'Slim', 'Ben Slim', datee);
    await helper.insertEtudiants(etud);

    etud = ListEtudiants(4, classId3, 'Foulen', 'Ben Foulen', datee);
    await helper.insertEtudiants(etud);
  }
}
