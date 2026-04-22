import 'package:flutter/material.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
        
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/arithmetic');
              },
              child: const Text("Arithmetic Screen"),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/automorphic');
              },
              child: Text("Automorphic Screen"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/armstrong');
              },
              child: const Text("Armstrong Screen"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/palidrome');
              },
              child: const Text("Palidrom Screen"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/student");
              },
              child: Text("Student Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
