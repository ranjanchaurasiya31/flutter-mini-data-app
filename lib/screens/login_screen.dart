import 'package:flutter/material.dart';
import '../services/local_storage.dart';
import 'signup_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: pass, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),

            ElevatedButton(
              child: Text("Login"),
              onPressed: () async {
                if (LocalStorage.validateUser(email.text, pass.text)) {
                  await LocalStorage.setLoggedIn(true);
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => HomeScreen()));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Invalid credentials")));
                }
              },
            ),

            TextButton(
              child: Text("Create Account"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => SignupScreen()));
              },
            )
          ],
        ),
      ),
    );
  }
}
