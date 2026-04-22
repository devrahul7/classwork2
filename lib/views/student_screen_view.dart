import 'package:classwork2/models/student_screen_model.dart';
import 'package:flutter/material.dart';
// import 'package:classwork2/models/student_screen_model.dart';

class StudentScreenView extends StatefulWidget {
  const StudentScreenView({super.key});

  @override
  State<StudentScreenView> createState() => _StudentScreenViewState();
}

class _StudentScreenViewState extends State<StudentScreenView> {
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  
  // 1. Added Form Key for validation
  final _formKey = GlobalKey<FormState>();
  
  String? _gender = "Male";
  String? _selectedBatch = "Batch 35";
  final List<String> _batches = ["Batch 35", "Batch 36", "Batch 37"];

  StudentScreenModel? submittedStudent;

  void _submitData() {
    // 2. Trigger validation
    if (_formKey.currentState!.validate()) {
      setState(() {
        submittedStudent = StudentScreenModel(
          firstName: _fnameController.text,
          lastName: _lnameController.text,
          gender: _gender!,
          batch: _selectedBatch!,
        );
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Submitted Successfully")),
      );
    } else {
      // If validation fails, clear previous results
      setState(() {
        submittedStudent = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // 3. Wrap everything in a Form widget
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _fnameController,
                decoration: const InputDecoration(labelText: "First Name", border: OutlineInputBorder()),
                // 4. Added Validator
                validator: (value) => (value == null || value.isEmpty) ? "Please enter first name" : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _lnameController,
                decoration: const InputDecoration(labelText: "Last Name", border: OutlineInputBorder()),
                // 4. Added Validator
                validator: (value) => (value == null || value.isEmpty) ? "Please enter last name" : null,
              ),
              const SizedBox(height: 10),
              const Text("Gender:", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio(value: "Male", groupValue: _gender, onChanged: (v) => setState(() => _gender = v.toString())),
                  const Text("Male"),
                  Radio(value: "Female", groupValue: _gender, onChanged: (v) => setState(() => _gender = v.toString())),
                  const Text("Female"),
                ],
              ),
              DropdownButtonFormField(
                value: _selectedBatch,
                items: _batches.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
                onChanged: (v) => setState(() => _selectedBatch = v.toString()),
                decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "Batch"),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: _submitData, child: const Text("Submit")),
              ),
              
              const SizedBox(height: 30),

              // --- Show details OR "Nothing submitted" message ---
              if (submittedStudent != null) ...[
                const Text("Submission Details:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text("First Name: ${submittedStudent!.firstName}"),
                Text("Last Name: ${submittedStudent!.lastName}"),
                Text("Gender: ${submittedStudent!.gender}"),
                Text("Batch: ${submittedStudent!.batch}"),
              ] else ...[
                const Center(
                  child: Text(
                    "No data submitted yet.",
                    style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}