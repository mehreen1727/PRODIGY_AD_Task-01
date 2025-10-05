import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const EquaMateApp());
}

class EquaMateApp extends StatelessWidget {
  const EquaMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EquaMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0F12),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const CalculatorScreen(),
    );
  }
}
//
// import 'package:flutter/material.dart';
// import 'screens/calculator_screen.dart';
//
// void main() {
//   runApp(const EquaMateApp());
// }
//
// class EquaMateApp extends StatelessWidget {
//   const EquaMateApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // A modern dark theme with accent color
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'EquaMate',
//       theme: ThemeData(
//         brightness: Brightness.dark,
//         scaffoldBackgroundColor: const Color(0xFF0E1114),
//         useMaterial3: true,
//         textTheme: const TextTheme(
//           bodyLarge: TextStyle(fontFamily: 'Inter'),
//         ),
//       ),
//       home: const CalculatorScreen(),
//     );
//   }
// }
