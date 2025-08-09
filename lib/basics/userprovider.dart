import 'package:flutter/material.dart';
import 'package:restart/basics/testdb.dart';
import 'userModel.dart';

class Userprovider extends ChangeNotifier {
  List<userModel> _users = [];
  List<userModel> get users => _users;
  Future<void> fetchusers() async {
    final data = await Testdb.getData();
    _users =
        data.map((user) => userModel.fromMap(user)).toList().reversed.toList();
    notifyListeners();
  }

  Future<void> adduser(userModel user) async {
    await Testdb.insertdata(user.name!, user.age!);
    await fetchusers();
  }

  Future<void> updateuser(userModel user) async {
    if (user.id != null) {
      await Testdb.updateuser(user.id!, user.name!, user.age!);
      await fetchusers();
    }
  }

  Future<void> deleteuser(int id) async {
    await Testdb.deleteuser(id);
    await fetchusers();
  }

  /* Future<void> Fetchuser() async {
    final data = await Testdb.getData();
    _users = data.map((user) => userModel.fromMap(user)).toList();
    notifyListeners();
  }*/
}
