import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginPage());
  }
}

class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      persistentFooterButtons: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: "By Signing in , you agree to our "),

              TextSpan(
                text: "Privacy policy ",
                style: TextStyle(color: Colors.blue, fontWeight: .bold),
              ),

              TextSpan(text: "and "),

              TextSpan(
                text: "Terms and conditions",
                style: TextStyle(color: Colors.blue, fontWeight: .bold),
              ),
            ],
          ),
        ),
      ],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 20,
            children: [
              //enter your email
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter your email",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: .circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),

                  prefixIcon: Icon(Icons.email),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: .circular(20),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                ),
              ),

              //enter your password
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter your password",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: .circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: Icon(Icons.remove_red_eye),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: .circular(20),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                ),
              ),
              // forgot password?

              Align(
                alignment: .centerRight,
                child: Text(
                  "forgot password?",
                  style: TextStyle(color: Colors.blue, fontWeight: .bold),
                ),
              ),

              //login button
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 50,
                  width: 300,

                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: .circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "LOGIN",
                      style: TextStyle(color: Colors.white, fontWeight: .bold),
                    ),
                  ),
                ),
              ),

              //Don't have an account? sign up
              Row(
                mainAxisAlignment: .center,
                spacing: 10,
                children: [
                  Text("don't have an account?"),
                  Text(
                    "Sign up",
                    style: TextStyle(color: Colors.blue, fontWeight: .bold),
                  ),
                ],
              ),

              //by singing in, you agree to our privacy policy and terms and conditons
            ],
          ),
        ),
      ),
    );
  }
}
