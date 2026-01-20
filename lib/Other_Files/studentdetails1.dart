import 'package:flutter/material.dart';

class Studentdetails1 extends StatefulWidget {
  const Studentdetails1({super.key});

  @override
  State<Studentdetails1> createState() => _Studentdetails1State();
}

class _Studentdetails1State extends State<Studentdetails1> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan[800],
        foregroundColor: Colors.white,

      ),
      body: Column(
        children: [
          Form(key: _formKey,
           child: Column(
            children: [
              ElevatedButton(onPressed: (){}, child: Text('Button')),

            ],
           ))
        ],
      ),

    );
  }
}