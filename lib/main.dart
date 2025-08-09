import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'basics/userprovider.dart';
import 'basics/withprocru.dart';
import 'basics/testapi.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => Userprovider()..fetchusers(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple, brightness: Brightness.light),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Colors.grey],
            ),
          ),
          //child: Center(
          //  child: textr(),
          //),
          /*child: Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: textr(),
            ),
          ),*/
          child: SafeArea(
              child: Align(
            alignment: Alignment.topCenter,
            child: Testapi(),
          )),
        ),
      ),
    );
  }
}
