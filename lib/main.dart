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
  int? _selectedValue; // added to fix undefined variable

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Form Profile Sederhana + Refresh Button
        appBar: AppBar(
          title: const Text('Form Profile Sederhana'),
          backgroundColor: Colors.white,
          actions: <Widget>[
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
              onPressed: () {
                setState(() {
                  /* just refresh */
                });
              },
            ),
          ],
        ),
        // TextField, add controller later
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nama Lengkap",
              ),
            ),
            const SizedBox(height: 20), // 20px space
            const Text("Jenis Kelamin: "),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Radio<int>(
                      value: 1,
                      groupValue: _selectedValue,
                      onChanged: (value) {
                        setState(() {
                          _selectedValue = value;
                        });
                      },
                    ),
                    const Text("Laki-Laki"),
                  ],
                ),
                const SizedBox(width: 20),
                Row(
                  children: [
                    Radio<int>(
                      value: 2,
                      groupValue: _selectedValue,
                      onChanged: (value) {
                        setState(() {
                          _selectedValue = value;
                        });
                      },
                    ),
                    const Text("Perempuan"),
                  ],
                ),
              ],
            ),
            // continue here
          ],
        ),
      ),
    );
  }
}

