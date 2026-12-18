import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(home: HomePage()));
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.network(
          "https://media.istockphoto.com/id/517188688/photo/mountain-landscape.jpg?s=612x612&w=0&k=20&c=A63koPKaCyIwQWOTFBRWXj_PwCrR4cEoOw2S9Q7yVl8=",
        ),
      ),
    );
  }
}

//4 types: asset image, network image, memory image, File image

//asset-> images, videos , documents, SOUND EFFECTS, animations, fonts

//1- get an image,
//2 - create a folder
//3- add the image to the folder
//4 - display the image
//5 - add the folder to pubspec.yaml
//6 - run the app
//7 - done