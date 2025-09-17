import 'package:flutter/material.dart';
import 'package:smart_ahwa_manager_app/services/get_it_service.dart';
import 'package:smart_ahwa_manager_app/views/splach_view.dart';

void main() {
  initGetIt();
  runApp(const SmartAhwaManagerApp());
}

class SmartAhwaManagerApp extends StatelessWidget {
  const SmartAhwaManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const SplachView(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }
}
