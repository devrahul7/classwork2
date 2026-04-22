import 'package:classwork2/views/arithmetic_screen_view.dart';
import 'package:flutter/material.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}



class _DashboardViewState extends State<DashboardView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(

        appBar: AppBar(title: Text("Dashboard Screen"),centerTitle: true,) ,
        body: Column(

            children: [

                ElevatedButton(onPressed: (){

                    Navigator.pushNamed(context, '/arithmetic');

                }, child: const Text("Arithmetic Screen")),

                ElevatedButton(onPressed: (){
                    Navigator.pushNamed(context, '/automorphic');
                }, child: Text("Automorphic Screen")),

                ElevatedButton(onPressed: (){
                    Navigator.pushNamed(context, '/armstrong');
                }, child: const Text("Armstrong Screen")),

                ElevatedButton(onPressed: (){
                    Navigator.pushNamed(context, '/palidrome');
                }, child: const Text("Palidrom Screen")),

                ElevatedButton(onPressed: (){
                    Navigator.pushNamed(context, "/student");
                }, child: Text("Student Screen"))

  




            ],


        ),



    );
  }
}




