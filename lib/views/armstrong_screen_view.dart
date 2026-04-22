import 'package:classwork2/models/armstrong_screen_model.dart';
import 'package:flutter/material.dart';
// Replace this with the actual path to your model file
// import 'package:classwork2/models/armstrong_screen_model.dart';

class ArmstrongScreenView extends StatefulWidget {
  const ArmstrongScreenView({super.key});

  @override
  State<ArmstrongScreenView> createState() => _ArmstrongScreenViewState();
}

class _ArmstrongScreenViewState extends State<ArmstrongScreenView> {
  // 1. Controller to get text and Key to validate the form
  final _numController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  // 2. Variable to store our result model
  ArmstrongScreenModel? result;

  void _onCheckPressed() {
    // Check if the input is valid (not empty and is a number)
    if (_formKey.currentState!.validate()) {
      int input = int.parse(_numController.text);
      setState(() {
        // Calling the static method from your model
        result = ArmstrongScreenModel.check(input);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Armstrong Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Input field with built-in validator
              TextFormField(
                controller: _numController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Number to check",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  if (int.tryParse(value) == null) {
                    return "Please enter a valid digit";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Action button
              ElevatedButton(
                onPressed: _onCheckPressed,
                child: const Text("Check Armstrong Number"),
              ),
              const SizedBox(height: 30),

              // Simple result display
              if (result != null)
                Text(
                  result!.isArmstrong 
                      ? "TRUE: It is an Armstrong Number" 
                      : "FALSE: It is NOT an Armstrong Number",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: result!.isArmstrong ? Colors.green : Colors.red,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}