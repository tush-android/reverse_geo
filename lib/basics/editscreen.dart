import 'package:flutter/material.dart';
import 'package:restart/basics/userModel.dart';
import 'package:restart/basics/userprovider.dart';
import 'package:provider/provider.dart';

class Editscreen extends StatefulWidget {
  final int Id;
  const Editscreen({super.key, required this.Id});

  @override
  State<Editscreen> createState() => _EditscreenState();
}

class _EditscreenState extends State<Editscreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<Userprovider>(context, listen: false);
      final user = provider.users.firstWhere((u) => u.id == widget.Id);
      _nameController.text = user.name ?? '';
      _ageController.text = user.age?.toString() ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Data"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: "Enter Name",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurple),
                  ),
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
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurple),
                  ),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? "Enter Age First...!"
                    : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final updateUser = userModel(
                      id: widget.Id,
                      name: _nameController.text,
                      age: int.parse(_ageController.text),
                    );
                    Provider.of<Userprovider>(context, listen: false)
                        .updateuser(updateUser);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text("User Updated Successfully")));
                  }
                },
                child: const Text("Update User"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
