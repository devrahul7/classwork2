import 'package:classwork2/views/arithmetic_screen_view.dart';
import 'package:classwork2/views/armstrong_screen_view.dart';
import 'package:classwork2/views/automorphic_screen_view.dart';
import 'package:classwork2/views/dashboard_view.dart';
import 'package:classwork2/views/palidrome_screen_view.dart';
import 'package:classwork2/views/student_screen_view.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(initialRoute: '/',
  routes: {
    '/': (context) => const DashboardView(),
    '/arithmetic': (context) => const ArithmeticScreenView(),
    '/armstrong': (context) => const ArmstrongScreenView(),
    '/automorphic': (context) => const AutomorphicScreenView(),
    '/palidrome':(context)=> const PalidromeScreenView(),
    '/student':(context)=> const StudentScreenView()
  },
    );
  }
}
