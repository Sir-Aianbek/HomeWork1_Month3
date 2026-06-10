import 'package:flutter/material.dart';
import 'package:todo_list_06flu/home/home_page.dart';

void main() {
  runApp(const MyApp());
}

// ══════════════════════════════════════════════════════════════
// Корневой виджет приложения — StatelessWidget
// ══════════════════════════════════════════════════════════════
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Список задач',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Первый экран — список задач
      home: const HomePage(),
    );
  }
}
