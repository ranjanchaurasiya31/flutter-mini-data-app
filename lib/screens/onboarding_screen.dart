import 'package:flutter/material.dart';
import '../services/local_storage.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to the App!", style: TextStyle(fontSize: 26)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Get Started"),
              onPressed: () async {
                await LocalStorage.setOnboardingSeen();
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => LoginScreen()));
              },
            )
          ],
        ),
      ),
    );
  }
}
