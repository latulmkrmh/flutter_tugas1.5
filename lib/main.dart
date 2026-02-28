import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Identitas Mahasiswa',
      home: const IdentitasPink(),
    );
  }
}

class IdentitasPink extends StatelessWidget {
  const IdentitasPink({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFC1D9), // pink muda
              Color(0xFFFFE4EC), // pink soft
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Judul
              const Text(
                'Identitas Mahasiswa',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFAD1457),
                ),
              ),

              const SizedBox(height: 30),

              // Card
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: const [
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: Color(0xFFFF80AB),
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 16),

                      Text(
                        'Lailatul Mukaromah',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF880E4F),
                        ),
                      ),

                      SizedBox(height: 16),
                      Divider(),

                      ListTile(
                        leading: Icon(Icons.confirmation_number,
                            color: Color(0xFFD81B60)),
                        title: Text('NPM'),
                        subtitle: Text('5230311072'),
                      ),
                      ListTile(
                        leading: Icon(Icons.school,
                            color: Color(0xFFD81B60)),
                        title: Text('Program Studi'),
                        subtitle: Text('S1 Sistem Informasi'),
                      ),
                      ListTile(
                        leading: Icon(Icons.account_balance,
                            color: Color(0xFFD81B60)),
                        title: Text('Universitas'),
                        subtitle:
                            Text('Universitas Teknologi Yogyakarta'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
