import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:restart/basics/userModel.dart';
import 'package:restart/basics/userprovider.dart';
import 'package:restart/basics/editscreen.dart';
import 'package:provider/provider.dart';

class ProCrud extends StatefulWidget {
  const ProCrud({super.key});

  @override
  State<ProCrud> createState() => _ProCrudState();
}

class _ProCrudState extends State<ProCrud> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch initial user data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Userprovider>(context, listen: false).fetchusers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final UserProvider = Provider.of<Userprovider>(context);
    final users = UserProvider.users;
    void _confirmDelete(BuildContext context, int id) {
      showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
                title: const Text("Delete User...!"),
                content:
                    const Text("Are You Sure You Want To Delete This User?"),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                      onPressed: () async {
                        await Provider.of<Userprovider>(context, listen: false)
                            .deleteuser(id);
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("User Deleted Successfully"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                      child: const Text("Delete"))
                ],
              ));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("CRUD With Provider"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Form(
                key: _formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: "Enter Name",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter Name First...!";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: "Enter Age",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter Age First...!";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (_formkey.currentState!.validate()) {
                          final user = userModel(
                            name: _nameController.text,
                            age: int.parse(_ageController.text),
                          );
                          Provider.of<Userprovider>(context, listen: false)
                              .adduser(user);
                          _nameController.clear();
                          _ageController.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "User Added Successfully",
                                style: TextStyle(color: Colors.white),
                              ),
                              duration: Duration(seconds: 2),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      child: const Text("Insert"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  height: MediaQuery.of(context).size.height * 0.5,
                  width: MediaQuery.of(context).size.width * 0.9,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(blurRadius: 5, color: Colors.black26)
                    ],
                  ),
                  child: users.isEmpty
                      ? const Center(
                          child: Text(
                            "No Users Found",
                          ),
                        )
                      : ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            final user = users[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: ListTile(
                                  title: Text("Name: ${user.name}"),
                                  subtitle: Text("Age: ${user.age}"),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          Icons.edit,
                                          color: Colors.green,
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => Editscreen(
                                                Id: user.id!,
                                              ),
                                            ),
                                          );
                                          Provider.of<Userprovider>(context,
                                                  listen: false)
                                              .fetchusers();
                                        },
                                      ),
                                      //const SizedBox(width: 10),
                                      IconButton(
                                          onPressed: () {
                                            _confirmDelete(context, user.id!);
                                          },
                                          icon: Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ))
                                    ],
                                  )),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
