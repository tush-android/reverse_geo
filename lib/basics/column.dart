import 'package:flutter/material.dart';

class Colunm extends StatelessWidget {
  const Colunm({super.key});

  @override
  Widget build(BuildContext context) {
    /*return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      //mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          //padding: EdgeInsets.all(20),
          color: Colors.greenAccent,
          child: Text(
            'item1',
            style: TextStyle(
                color: Colors.red, fontSize: 40, fontWeight: FontWeight.bold),
          ),
        ),
        Container(
          //width: double.infinity,
          color: Colors.tealAccent,
          child: Text(
            "Item 2",
            style: TextStyle(
                color: Colors.cyan, fontSize: 40, fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  */
    /*return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Flexible(
          flex: 1,
          child: Container(
            //padding: EdgeInsets.all(20),
            color: Colors.greenAccent,
            child: Text(
              'item1',
              style: TextStyle(
                  color: Colors.red, fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Flexible(
          flex: 1,
          child: Container(
            //padding: EdgeInsets.all(20),
            color: Colors.greenAccent,
            child: Text(
              'item2',
              style: TextStyle(
                  color: Colors.red, fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Container(
          //padding: EdgeInsets.all(20),
          color: Colors.greenAccent,
          child: Text(
            'item3',
            style: TextStyle(
                color: Colors.red, fontSize: 40, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );*/
    /*return Card(
      elevation: 4,
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        //padding: EdgeInsets.all(16),
        child: Text(
          "This is Card",
          textAlign: TextAlign.center,
        ),
      ),
    );*/
    /*return SingleChildScrollView(
        child: Center(
      child: Container(
        alignment: Alignment.topCenter,
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            50,
            (index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('Hello ${index + 1}', style: TextStyle(fontSize: 18)),
            ),
          ),
        ),
      ),
    ));*/
    /*return Placeholder(
      color: Colors.red,
      strokeWidth: 20,
      fallbackHeight: 100,
      fallbackWidth: 100,
    );*/
    /*return AppBar(
      title: Text('My App'),
      backgroundColor: Colors.teal,
      actions: [
        IconButton(
          icon: Icon(Icons.settings),
          onPressed: () {},
        ),
      ],
    );*/
    return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Colors.white,
        child: Column(
          children: <Widget>[
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text("Click here"),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.blueAccent,
                  backgroundColor: Colors.black),
              child: const Text("Submit"),
            ),
            /* Icon(
              Icons.favorite,
              color: Colors.red,
              size: 30,
            ),*/
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.favorite,
                color: Colors.red,
                size: 30,
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: Colors.green,
                child: const Icon(Icons.add),
              ),
            ),
            Image.asset(
              'assets/image.jpg',
              width: 100,
              height: 100,
            ),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text("Kapadi Tushar"),
                    subtitle: const Text("Flutter Developer Intern"),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () {},
                  )
                ],
              ),
            )
          ],
        ));
  }
}
