import 'package:flutter/material.dart';
import 'screens/landing_screen.dart';
// Import file lainnya jika sudah ada isinya
// import 'screens/login_screen.dart'; 
// import 'screens/signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pharmacy App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        // Sementara saya arahkan ke Placeholder agar tidak error saat diklik
        '/login': (context) => const Scaffold(body: Center(child: Text("Halaman Login Belum Dibuat"))),
        '/signup': (context) => const Scaffold(body: Center(child: Text("Halaman Signup Belum Dibuat"))),
      },
    );
  }
}