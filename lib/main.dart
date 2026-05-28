import 'package:flutter/material.dart';
import 'package:praktikum_1/dashboardPage.dart';
import 'package:praktikum_1/homepage.dart';
import 'package:praktikum_1/splashScreen2.dart';
// 1462000096_Rafly Ratunuman
//fungsi untuk menjalankan aplikasi

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  Widget build(BuildContext context){
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tugas Praktikum 1_Praktikum PAB',
        home: const SplashScreen2(),
        routes :{
          
          '/dashboard': (context) => DashboardPage(),
        }

    );
  }
}