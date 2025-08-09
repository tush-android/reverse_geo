import "package:flutter/material.dart";
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:restart/basics/Dbhelper.dart';
import 'package:restart/basics/testdb.dart';

class Crudwithstate extends StatefulWidget {
  const Crudwithstate({super.key});

  @override
  State<Crudwithstate> createState() => _CrudwithstateState();
}

class _CrudwithstateState extends State<Crudwithstate> {
  @override
  List<Map<String, dynamic>> users = [];
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  int? selectedId;
  void _insertUser() async {
    if (_formKey.currentState!.validate()) {
      String name = _nameController.text;
      final agetext = _ageController.text;
      int age = int.tryParse(agetext) ?? 0;
      // Call the insert user method from Dbhelper
      await Testdb.insertdata(name, age);
      getData();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('User $name inserted successfully!')),
      );
      _nameController.clear();
      _ageController.clear();
    }
  }

  void _setUpdateField(Map<String, dynamic> user) {
    _nameController.text = user['name'];
    _ageController.text = user['age'].toString();
    selectedId = user['id'];
  }

  void _updateUser() async {
    if (_formKey.currentState!.validate() && selectedId != null) {
      await Testdb.updateuser(
          selectedId!, _nameController.text, int.parse(_ageController.text));
    }
  }

  void getData() async {
    final data = await Testdb.getData();
    setState(() {
      users = data;
    });
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Username First...";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: _ageController,
                decoration: const InputDecoration(
                  labelText: "Age",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Age First...!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  _insertUser();
                },
                child: const Text("Insert User"),
              ),
              const SizedBox(
                height: 20,
              ),
              /*
                Expanded(child: ListView.builder(itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text('${user['age']}'),
                    ),
                    title: Text(user['name']),
                    subtitle: Text('Age: ${user['age']}'),
                  );
                }))*/
              Expanded(
                  child: users.isEmpty
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.info_outline,
                                size: 60, color: Colors.red),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              "No Data Available",
                              style: TextStyle(fontSize: 18, color: Colors.red),
                            )
                          ],
                        )
                      : ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            final user = users[index];
                            return Card(
                              child: ListTile(
                                title: Text("Name: ${user['name']}"),
                                subtitle: Text("Age: ${user['age']}"),
                                leading: CircleAvatar(
                                  child: Text('${user['age']}'),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () {},
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        showDialog(
                                            context: context,
                                            builder: (ctx) => AlertDialog(
                                                  title: const Text(
                                                      "Delete User Confirmation"),
                                                  content: const Text(
                                                      "Are you sure you want to delete this user?"),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(ctx).pop();
                                                      },
                                                      child:
                                                          const Text("Cancel"),
                                                    ),
                                                    TextButton(
                                                      onPressed: () async {
                                                        await Testdb.deleteuser(
                                                            user['id']);
                                                        getData();
                                                        Navigator.of(ctx).pop();
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(SnackBar(
                                                                content: Text(
                                                                    'User ${user['name']} deleted successfully!')));
                                                      },
                                                      child:
                                                          const Text("Delete"),
                                                    ),
                                                  ],
                                                ));
                                      },
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                            );
                            /* Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Icon(Icons.person),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("${user['name']}",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18)),
                                      Text(
                                        "Age: ${user['age']}",
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );*/
                          })),
            ],
          ),
        ));
  }
}
