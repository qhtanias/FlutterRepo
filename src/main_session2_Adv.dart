import 'package:material_ui/material_ui.dart';

//hot reload- control+S=> SAVE

//hot restart
void main() {
  runApp(MaterialApp(theme: ThemeData.dark(), home: HomePage()));
}

//theme- light mode, dark mode
class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("hello world"),
        centerTitle: false,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.info_outline)),
        ],
      ),

      //SingleChildScrollView
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            spacing: 20,
            children: [
              Container(
                height: 200,
                width: 500,

                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "UI concepts worth existing",
                    style: TextStyle(fontSize: 20, fontWeight: .bold),
                  ),
                ),
              ),
              Container(
                height: 200,
                width: 500,

                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "UI concepts worth existing",
                    style: TextStyle(fontSize: 20, fontWeight: .bold),
                  ),
                ),
              ),
              Container(
                height: 200,
                width: 500,

                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "UI concepts worth existing",
                    style: TextStyle(fontSize: 20, fontWeight: .bold),
                  ),
                ),
              ),
              Container(
                height: 200,
                width: 500,

                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "UI concepts worth existing",
                    style: TextStyle(fontSize: 20, fontWeight: .bold),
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
