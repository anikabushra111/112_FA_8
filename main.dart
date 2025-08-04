import 'package:flutter/material.dart';

void main() {
  runApp(const MyIDApp());
}

class MyIDApp extends StatelessWidget {
  const MyIDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital ID Card',
      debugShowCheckedModeBanner: false,
      home: const IDCardScreen(),
    );
  }
}

class IDCardScreen extends StatelessWidget {
  const IDCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Digital ID Card',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    'https://cdn-icons-png.flaticon.com/128/1077/1077012.png',
                  ), // Add image in assets
                ),
                const SizedBox(height: 16),
                const Text(
                  'Anika Bushra',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Batch-61, Department of CSE',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                const Divider(thickness: 1),
                const ListTile(
                  leading: Icon(Icons.perm_identity),
                  title: Text('ID: 0182310012101112'),
                ),
                const ListTile(
                  leading: Icon(Icons.email),
                  title: Text('anika@gmail.com'),
                ),
                const ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('+880 1700 000000'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
