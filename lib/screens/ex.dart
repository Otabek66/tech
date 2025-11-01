import 'package:flutter/material.dart';

class ExPage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<ExPage> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(body:SingleChildScrollView(
    //  controller: controller,
     child: Column(
       children: [Container(color: Colors.amber,height: 222,width: 333,)],
     ),
   ),);
    
  }
}
