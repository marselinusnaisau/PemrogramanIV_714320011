import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  late SharedPreferences loginData;

  String username = "";

  // PERUBAHAN WARNA UTAMA KE ORANYE
  static const Color primaryOrange = Colors.orange;
  // PERUBAHAN WARNA AKSEN KE ORANYE MUDA
  static final Color accentOrange = Colors.orange.shade400;

  void initial() async {
    loginData = await SharedPreferences.getInstance();
    setState(() {
      username = loginData.getString('username') ?? "";
    });
  }

  @override
  void initState() {
    super.initState();
    initial();
  }

  void _doLogout() {
    bool remember = loginData.getBool('rememberMe') ?? false;

    loginData.setBool('login', true);

    if (!remember) {
      loginData.remove('username');
      loginData.remove('remembered_username');
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: primaryOrange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          // PERUBAHAN LAYOUT UTAMA: Menggunakan Card
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Agar Card tidak memenuhi layar
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Elemen Sederhana Baru: Ikon Profil
                  Icon(
                    Icons.account_circle,
                    size: 80,
                    color: primaryOrange,
                  ),
                  const SizedBox(height: 20),

                  Text(
                    'Welcome to Home',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primaryOrange,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Divider(color: accentOrange),
                  const SizedBox(height: 10),

                  // Menampilkan Username
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person, color: accentOrange),
                      const SizedBox(width: 8),
                      Text(
                        'User: $username',
                        style: TextStyle(fontSize: 18, color: Colors.black87),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Tombol Logout
                  SizedBox(
                    width: double.infinity, // Membuat tombol full width dalam Card
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryOrange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: _doLogout,
                      child: const Text('Logout', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}