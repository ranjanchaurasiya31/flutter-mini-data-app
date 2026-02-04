import 'package:flutter/material.dart';
import '../services/local_storage.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var addresses = LocalStorage.addresses;

    return Scaffold(
      appBar: AppBar(
        title: Text("Your Addresses"),
        actions: [
          IconButton(
              icon: Icon(Icons.logout),
              onPressed: () async {
                await LocalStorage.logout();
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => LoginScreen()));
              })
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: addressController, decoration: InputDecoration(labelText: "Enter Address")),

            ElevatedButton(
              child: Text("Done"),
              onPressed: () async {
                await LocalStorage.saveAddress(addressController.text);
                addressController.clear();
                setState(() {});
              },
            ),

            Expanded(
              child: ListView.builder(
                itemCount: addresses.length,
                itemBuilder: (_, i) => ListTile(title: Text(addresses[i])),
              ),
            )
          ],
        ),
      ),
    );
  }
}
