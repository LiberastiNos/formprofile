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
  int? _selectedValue;
  bool _isOlahraga = false;
  bool _isMusik = false;
  bool _isMembaca = false;
  bool _isBermainGame = false;
  bool _isChecked = false;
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
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nama Lengkap",
              ),
            ),
            const SizedBox(height: 20),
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
            const SizedBox(height: 20),
            const Text("Hobi: "),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CheckboxListTile(
                  title:  const Text("Olahraga"),
                  value: _isOlahraga,
                  onChanged: (bool? value) {
                    setState(() {
                      _isOlahraga = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  title:  const Text("Musik"),
                  value: _isMusik,
                  onChanged: (bool? value) {
                    setState(() {
                      _isMusik = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  title:  const Text("Membaca"),
                  value: _isMembaca,
                  onChanged: (bool? value) {
                    setState(() {
                      _isMembaca = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  title:  const Text("Bermain Game"),
                  value: _isBermainGame,
                  onChanged: (bool? value) {
                    setState(() {
                      _isBermainGame = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
              ],
            ),
            SwitchListTile(
                title: const Text("Saya menyetujui Syarat dan Ketentuan"),
                value: _isChecked,
                onChanged: (bool newValue) {
                    setState((){
                        _isChecked = newValue;  
                    });
                },
            ),
          ],
        ),
      ),
    );
  }
}

