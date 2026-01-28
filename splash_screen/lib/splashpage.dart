import 'dart:async';

import 'package:flutter/material.dart';
import 'package:splash_screen/DashBoardpage.dart';

class Splashpage extends StatefulWidget{
  @override
  State<Splashpage> createState() => _SplashpageState();
}
class _SplashpageState extends State<Splashpage> {
  @override
  //code here
  void initState(){
    super.initState();
    Timer(Duration(seconds:2), (){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context)=> Dashboard(),
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        color: Colors.red,
        child:Center(child: Text("SDMHUB",
          style: TextStyle(fontSize: 42,
              fontWeight:FontWeight.w700,
              color: Colors.yellowAccent),),)
      ),
    );
  }
}