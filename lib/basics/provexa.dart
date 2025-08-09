import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providerfile.dart';

class procounterapp extends StatelessWidget {
  const procounterapp({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProvider = Provider.of<CounterProvider>(context);
    return Column(
      children: [
        Text(
          'Total Count: ${counterProvider.c}',
          style: const TextStyle(
              fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 20,
        ),
        ElevatedButton(
          onPressed: counterProvider.increment,
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          child: const Text("Click Here"),
        ),
      ],
    );
  }
}
