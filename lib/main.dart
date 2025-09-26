import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int? _selectedValue;
  bool _isOlahraga = false;
  bool _isMusik = false;
  bool _isMembaca = false;
  bool _isBermainGame = false;
  bool _isChecked = false;
  String _nama = "";
  String _gender = "";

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
                  _selectedValue = null;
                  _isOlahraga = false;
                  _isMusik = false;
                  _isMembaca = false;
                  _isBermainGame = false;
                  _isChecked = false;
                  _nama = "";
                  _gender = "";
                });
              },
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: (value) {
                _nama = value;
              },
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
                          _gender = "Laki-Laki";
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
                          _gender = "Perempuan";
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
                  title: const Text("Olahraga"),
                  value: _isOlahraga,
                  onChanged: (bool? value) {
                    setState(() {
                      _isOlahraga = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  title: const Text("Musik"),
                  value: _isMusik,
                  onChanged: (bool? value) {
                    setState(() {
                      _isMusik = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  title: const Text("Membaca"),
                  value: _isMembaca,
                  onChanged: (bool? value) {
                    setState(() {
                      _isMembaca = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                CheckboxListTile(
                  title: const Text("Bermain Game"),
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
                setState(() {
                  _isChecked = newValue;
                });
              },
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isChecked
                        ? () {
                            List<String> hobbies = [];
                            if (_isOlahraga) hobbies.add("Olahraga");
                            if (_isMusik) hobbies.add("Musik");
                            if (_isMembaca) hobbies.add("Membaca");
                            if (_isBermainGame) hobbies.add("Bermain Game");

                            String hobbyText = hobbies.isNotEmpty ? hobbies.join(", ") : "Tidak ada";
                            String syaratText = _isChecked ? "Ya" : "Tidak";

                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text("Data Profil Anda"),
                                  content: Text(
                                      "Nama: $_nama\nJenis Kelamin: $_gender\nHobi: $hobbyText\nMenyetujui Syarat: $syaratText"),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Tutup"),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                        : null,
                    child: const Text("Submit"),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

