import 'package:flutter/material.dart';
import '../services/local_storage.dart';

class SignupScreen extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: pass, decoration: InputDecoration(labelText: "Password")),

            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Signup"),
              onPressed: () async {
                await LocalStorage.saveUser(email.text, pass.text);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
