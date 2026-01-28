import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
          color: Colors.yellowAccent,
          child:Center(child: Text("SDMHUB",
            style: TextStyle(fontSize: 42,
                fontWeight:FontWeight.w700,
                color: Colors.red),),)
      ),
    );
  }
}