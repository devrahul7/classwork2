import 'package:classwork2/models/arithmetic_screen_model.dart';
import 'package:flutter/material.dart';

class ArithmeticScreenView extends StatefulWidget {
  const ArithmeticScreenView({super.key});

  @override
  State<ArithmeticScreenView> createState() => _ArithmeticScreenViewState();
}

class _ArithmeticScreenViewState extends State<ArithmeticScreenView> {
double firstNum=0;

double secondNum=0;
double result=0;

 late ArithmeticScreenModel am;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("Arithmetic Screen"),centerTitle: true,),
      body: Column(

        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(

              onChanged: (value){
              firstNum = double.parse(value);
            },
              decoration: InputDecoration(labelText: "Enter First Num",border: OutlineInputBorder()),
            
            
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              
              
              onChanged: (value){
              secondNum = double.parse(value);
            },
              decoration: InputDecoration(labelText: "Enter Second Number",border: OutlineInputBorder()),
            
            
            
            ),
          ),

           


    ElevatedButton(onPressed: (){

    
    ArithmeticScreenModel am = ArithmeticScreenModel(
      firstNum: firstNum, 
      secondNum: secondNum,);
      setState(() {
        result =am.add();
      });

          }, child: Text("Add")),
          SizedBox(height: 4,),

          Text("result : $result")




        ],



        
      ),
    );
  }
}