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
double addresult=0;
double subtractresult=0;
double multiplicationresult=0;
double divisionresult=0;
double modulusresult=0;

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
            validator: (value) {
              if (value == null){
                return "please enter first num";
              }
              return null;
            },
            
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              
              
              onChanged: (value){
              secondNum = double.parse(value);
            },
              decoration: InputDecoration(labelText: "Enter Second Number",border: OutlineInputBorder()),
            
            validator: (value) {
              if (value ==null){
                return  "enter 2nd comp";
              }
              return null;
            },
            
            ),
          ),

           


    ElevatedButton(onPressed: (){

    ArithmeticScreenModel am = ArithmeticScreenModel(
      firstNum: firstNum, 
      secondNum: secondNum,);
      setState(() {
        addresult =am.add();
      });

          }, child: Text("Add")),
          SizedBox(height: 4,),

          Text("addresult : $addresult"),

      ElevatedButton(onPressed: (){
            ArithmeticScreenModel am =ArithmeticScreenModel(firstNum: firstNum, secondNum: secondNum);

            setState(() {
              subtractresult = am.subtract();
            });

          }, child: Text("Subtract")),
          Text("subtractresult: $subtractresult"),

          ElevatedButton(onPressed: (){
            ArithmeticScreenModel am =ArithmeticScreenModel(firstNum: firstNum, secondNum: secondNum);

            setState(() {
              multiplicationresult = am.multiplication();
            });
          }, child: Text("Multiplication")),Text("Multiplication result $multiplicationresult"),

          ElevatedButton(onPressed: (){
            ArithmeticScreenModel am =ArithmeticScreenModel(firstNum: firstNum, secondNum: secondNum);

            setState(() {
              divisionresult = am.divide();
            });
          }, child: Text("Divide")),Text("Division result $divisionresult"),

          ElevatedButton(onPressed: (){
            ArithmeticScreenModel am = ArithmeticScreenModel(firstNum: firstNum, secondNum: secondNum);

            setState(() {
              modulusresult = am.modulus();
            });
            
          }, child: Text("Modulus")),Text("Modulus result % : $modulusresult")




        ],



        
      ),
    );
  }
}