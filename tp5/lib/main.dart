import 'package:flutter/material.dart';
import 'models/scol_list.dart';
import 'util/dbuse.dart';
import 'ui/scol_list_dialog.dart';
import 'ui/students_screen.dart';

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
  List<ScolList> scolList = [];
  late dbuse helper;
  late ScolListDialog dialog;

  @override
  void initState() {
    dialog = ScolListDialog();
    helper = dbuse();
    super.initState();
    showData();
  }

  Future<void> showData() async {
    await helper.openDb();
    List<ScolList> dbClasses = await helper.getClasses();
    setState(() {
      scolList = dbClasses;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Classes list'),
      ),
      body: ListView.builder(
          itemCount: scolList.length,
          itemBuilder: (BuildContext context, int index) {
            return Dismissible(
              key: Key(scolList[index].codClass.toString()),
              onDismissed: (direction) {
                String strName = scolList[index].nomClass;
                helper.deleteList(scolList[index]);
                setState(() {
                  scolList.removeAt(index);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("$strName deleted")));
              },
              child: ListTile(
                title: Text(scolList[index].nomClass),
                leading: CircleAvatar(
                  child: Text(scolList[index].codClass.toString()),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => StudentsScreen(scolList[index])),
                  );
                },
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) => dialog.buildDialog(
                          context, scolList[index], false),
                    ).then((_) => showData());
                  },
                ),
              ),
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) => dialog.buildDialog(
                context, ScolList(0, '', 0), true),
          ).then((_) => showData()); // Refresh data after dialog closes
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.pink,
      ),
    );
  }
}
