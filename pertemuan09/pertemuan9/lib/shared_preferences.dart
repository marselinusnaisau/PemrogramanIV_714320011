import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyShared extends StatefulWidget {
  const MyShared({super.key});
  @override
  State<MyShared> createState() {
    return _MySharedState();
  }
}

class _MySharedState extends State<MyShared> {
  late SharedPreferences prefs;
  final TextEditingController _dataAja = TextEditingController();
  String name = "";

  // Definisikan warna oranye di sini untuk konsistensi
  static const Color primaryOrange = Colors.orange;
  static const Color primaryTextColor = Colors.black; // Warna teks default

  @override
  void dispose() {
    _dataAja.dispose();
    super.dispose();
  }

  save() async {
    prefs = await SharedPreferences.getInstance();
    prefs.setString('Inidata', _dataAja.text);
    _dataAja.text = "";
  }

  retrieve() async {
    prefs = await SharedPreferences.getInstance();
    name = prefs.getString('Inidata') ?? "";
    setState(() {});
  }

  delete() async {
    prefs = await SharedPreferences.getInstance();
    prefs.remove('Inidata');
    name = "";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: const Text("Shared Preferences"),
        // PERUBAHAN 1: AppBar Background Color
        backgroundColor: primaryOrange,
        foregroundColor: Colors.white, // Menjaga warna teks AppBar tetap putih
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _dataAja,
              decoration: InputDecoration(
                border: const OutlineInputBorder(
                  // PERUBAHAN 2: Border Color
                  borderSide: BorderSide(color: primaryOrange),
                ),
                focusedBorder: const OutlineInputBorder(
                  // PERUBAHAN 3: Focused Border Color
                  borderSide: BorderSide(color: primaryOrange, width: 2),
                ),
                hintText: "Masukkan sesuatu",
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              // PERUBAHAN 4: Button Background Color
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                foregroundColor: Colors.white,
              ),
              child: const Text("Simpan"),
              onPressed: save,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: TextEditingController(text: name),
              readOnly: true,
              decoration: InputDecoration(
                border: const OutlineInputBorder(
                  // PERUBAHAN 5: Border Color (ReadOnly Field)
                  borderSide: BorderSide(color: primaryOrange),
                ),
                focusedBorder: const OutlineInputBorder(
                  // PERUBAHAN 6: Focused Border Color (ReadOnly Field)
                  borderSide: BorderSide(color: primaryOrange, width: 2),
                ),
                hintText: "Data Result",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // PERUBAHAN 7: Button Background Color
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                foregroundColor: Colors.white,
              ),
              child: const Text("Get Value"),
              onPressed: retrieve,
            ),
            ElevatedButton(
              // PERUBAHAN 8: Button Background Color
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                foregroundColor: Colors.white,
              ),
              child: const Text("Delete Value"),
              onPressed: delete,
            ),
          ],
        ),
      ),
    );
  }
}