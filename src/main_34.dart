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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 20,
            children: [
              // Best products -> see all

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best products",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE
              //products

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                    Container(height: 100, width: 100, color: Colors.purple),
                  ],
                ),
              ),

              // Best seller -> see all
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best awawd",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Seller",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("see all"),
                ],
              ), // SECTION TITLE

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 20,
                  children: [
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                    Container(height: 100, width: 100, color: Colors.orange),
                  ],
                ),
              ),
              //products
              //products

              // Recommneded products.  -> see all
              //products
            ],
          ),
        ),
      ),
    );
  }
}
