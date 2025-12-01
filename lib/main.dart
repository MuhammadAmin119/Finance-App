import 'package:finance_app/screens/home_screen.dart';
import 'package:finance_app/screens/lock_screen.dart';
import 'package:finance_app/screens/login_screen.dart';
import 'package:finance_app/screens/profile_screen.dart';
import 'package:finance_app/services/storage_service.dart';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init(); // ! GetStorage tanitib ketish prayekt
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Finance app',
      theme: ThemeData(colorScheme: ColorScheme.light(primary: Colors.green)),
      home: ProfileScreen(), //StorageService.malumotOqish('email') != null
      //     ? LockScreen()
      //     : LoginScreen(),
    );
  }
}
