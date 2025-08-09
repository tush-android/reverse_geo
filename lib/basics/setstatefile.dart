import 'package:flutter/material.dart';

class Counterapp extends StatefulWidget {
  const Counterapp({super.key});

  @override
  State<Counterapp> createState() => _CounterappState();
}

class _CounterappState extends State<Counterapp> {
  int c = 0;
  void increment() {
    setState(() {
      c++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Total Count: $c',
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 40, color: Colors.white),
        ),
        const SizedBox(
          height: 20,
        ),
        ElevatedButton(
            onPressed: increment, child: const Text('Click To Increment')),
      ],
    );
  }
}
