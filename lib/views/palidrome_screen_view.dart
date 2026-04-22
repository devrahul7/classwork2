import 'package:classwork2/models/palidrome_screen_model.dart';
import 'package:flutter/material.dart';
// import 'package:classwork2/models/palidrome_screen_model.dart';

class PalidromeScreenView extends StatefulWidget {
  const PalidromeScreenView({super.key});

  @override
  State<PalidromeScreenView> createState() => _PalidromeScreenViewState();
}

class _PalidromeScreenViewState extends State<PalidromeScreenView> {
  final _numController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  PalidromeScreenModel? result;

  void _onCheckPressed() {
    if (_formKey.currentState!.validate()) {
      int input = int.parse(_numController.text);
      setState(() {
        result = PalidromeScreenModel.check(input);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Palindrome Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _numController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Please enter a number";
                  if (int.tryParse(value) == null) return "Invalid number";
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _onCheckPressed,
                child: const Text("Check Palindrome"),
              ),
              const SizedBox(height: 30),
              
              if (result != null)
                Text(
                  result!.isPalindrome 
                      ? "TRUE: ${result!.value} is a Palindrome" 
                      : "FALSE: Not a Palindrome (Reversed: ${result!.reversedValue})",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: result!.isPalindrome ? Colors.green : Colors.red,
                  ),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ),
      ),
    );
  }
}