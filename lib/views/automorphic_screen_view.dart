import 'package:classwork2/models/automorphic_screen_model.dart';
import 'package:flutter/material.dart';

class AutomorphicScreenView extends StatefulWidget {
  const AutomorphicScreenView({super.key});

  @override
  State<AutomorphicScreenView> createState() => _AutomorphicScreenViewState();
}

class _AutomorphicScreenViewState extends State<AutomorphicScreenView> {
  
  // Controller to get text from the field
  final TextEditingController _numController = TextEditingController();
  
  // This will store the result of our calculation
  AutomorphicScreenModel? resultModel;

  void _onCheckPressed() {
    // Parse the input string to integer
    int? input = int.tryParse(_numController.text);

    if (input != null) {
      setState(() {
        // Use the static method from the model to get the data
        resultModel = AutomorphicScreenModel.check(input);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("Automorphic Screen"),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
         children: [
            TextFormField(
              controller: _numController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Number to check",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 26),
            ElevatedButton(
              onPressed: _onCheckPressed,
              child: const Text("Check Number is Automorphic or not"),
            ),
            const SizedBox(height: 20),
            
            // Displaying the result
            if (resultModel != null)
              Text(
                resultModel!.isAutomorphic 
                    ? "${resultModel!.value} is an Automorphic Number! (Square: ${resultModel!.square})" 
                    : "${resultModel!.value} is NOT an Automorphic Number.",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: resultModel!.isAutomorphic ? Colors.green : Colors.red,
                ),
              ),
          ],
        
        
        
        ),
      ),
    );
  }
}