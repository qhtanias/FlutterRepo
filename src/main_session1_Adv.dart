import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple,
        appBar: AppBar(
          centerTitle: false,
          backgroundColor: Colors.orange,
          title: Text("HELLO WORLD"),
        ),
        //error: OVERFLOW
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Container(height: 200, width: 200, color: Colors.pink),
              Container(height: 200, width: 200, color: Colors.blue),
              Container(height: 200, width: 200, color: Colors.brown),
              Container(height: 200, width: 200, color: Colors.yellow),
              Container(height: 200, width: 200, color: Colors.pink),
              Container(height: 200, width: 200, color: Colors.blue),
              Container(height: 200, width: 200, color: Colors.brown),
              Container(height: 200, width: 200, color: Colors.yellow),
              Container(height: 200, width: 200, color: Colors.pink),
              Container(height: 200, width: 200, color: Colors.blue),
              Container(height: 200, width: 200, color: Colors.brown),
              Container(height: 200, width: 200, color: Colors.yellow),
              Container(height: 200, width: 200, color: Colors.pink),
              Container(height: 200, width: 200, color: Colors.blue),
              Container(height: 200, width: 200, color: Colors.brown),
              Container(height: 200, width: 200, color: Colors.yellow),
              Container(height: 200, width: 200, color: Colors.pink),
              Container(height: 200, width: 200, color: Colors.blue),
              Container(height: 200, width: 200, color: Colors.brown),
              Container(height: 200, width: 200, color: Colors.yellow),
              Container(height: 200, width: 200, color: Colors.pink),
              Container(height: 200, width: 200, color: Colors.blue),
              Container(height: 200, width: 200, color: Colors.brown),
              Container(height: 200, width: 200, color: Colors.yellow),
            ],
          ),
        ),
      ),
    ),
  );
}
//Material -> android

//cupertino -> IOS