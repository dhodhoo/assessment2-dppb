import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class LoginPetugasPage extends StatelessWidget {
  LoginPetugasPage({super.key});

  final TextEditingController _namaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Petugas'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: 'Nama Petugas',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                final nama = _namaController.text.trim();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DashboardPage(
                      namaPetugas:
                          nama.isEmpty ? 'Petugas Bandung' : nama,
                    ),
                  ),
                );
              },
              child: Text('Masuk Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
