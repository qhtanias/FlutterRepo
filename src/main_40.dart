import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        itemCount: 5,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: colors[index],
              child: Center(child: Text(texts[index])),
            ),
          );
        },
      ),
      // body: ListView.builder(
      //   itemCount: 5,
      //   itemBuilder: (context, index) {
      //     //0-> itemcount
      //     return Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 200,
      //         width: 500,
      //         color: colors[index],
      //         child: Center(child: Text(texts[index])),
      //       ),
      //     );
      //   },
      // ),
    );
  }
}

List colors = [
  Colors.purple,
  Colors.green,
  Colors.yellow,
  Colors.deepOrange,
  Colors.red,
];

List texts = ["test1", "test2", "test3", "test4", "test5"];
