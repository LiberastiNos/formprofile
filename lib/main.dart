import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Form Profile Sederhana + Refresh Button
        appBar: AppBar(
            title: Text('Form Profile Sederhana'), 
            backgroundColor: Colors.white,
            actions: <Widget>[
                IconButton(
                    icon: const Icon(Icons.refresh),
                    tooltip: 'Refresh',
                    onPressed: () {
                        setState(() { /* just refresh */ });
                    },
                ),
            ],
        ),
        // TextField, add controller later
        body:
            TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Nama Lengkap",
                ),
            ),
      )
    );
  }
}
