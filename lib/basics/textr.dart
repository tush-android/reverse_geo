import 'package:flutter/material.dart';

class textr extends StatelessWidget {
  const textr({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: Colors.white,
          gradient: LinearGradient(colors: [Colors.orange, Colors.green])),
      height: 200,
      width: 400,
      child: /* Text:= Text(
        "Hello This is Restart dhyan rakho bhai",
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.none,
          decorationStyle: TextDecorationStyle.dashed,
        ),*/
          RichText(
        textAlign: TextAlign.end,
        text: const TextSpan(
            text: "Hello",
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
            ),
            children: <TextSpan>[
              TextSpan(
                  text: "world",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 19.0,
                  )),
              TextSpan(
                text: "!!!....",
                style: TextStyle(color: Colors.cyanAccent),
              )
            ]),
      ),
    );
  }
}
