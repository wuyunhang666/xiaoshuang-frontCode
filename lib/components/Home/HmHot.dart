import 'package:flutter/material.dart';

class Hmhot extends StatefulWidget {
  Hmhot({Key? key}) : super(key: key);

  @override
  _HmhotState createState() => _HmhotState();
}

class _HmhotState extends State<Hmhot> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      height: 200,
      color: Colors.blue,
      alignment: Alignment.center,
       child: Text('热门',style: TextStyle(color: Colors.white,fontSize: 16),),
    );
  }
}