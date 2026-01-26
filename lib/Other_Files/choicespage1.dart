import 'package:flutter/material.dart';

class Choicespage1 extends StatefulWidget {
  const Choicespage1({super.key});

  @override
  State<Choicespage1> createState() => _Choicespage1State();
}

class _Choicespage1State extends State<Choicespage1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color.fromARGB(255, 33, 152, 199),
      body: Column(
        children: [
          DecoratedBox(decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.blue,
            
            
          ),
          child: ElevatedButton(onPressed: (){
            
          }, child: Text('Yeah Baby')),),

          DecoratedBox(decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.blue,
            
            
          ),
          child: ElevatedButton(onPressed: (){
            
          }, child: Text('Yeah Baby')),)
        ],
        
      ),

      
    );
  }
}