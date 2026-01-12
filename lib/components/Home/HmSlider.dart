import 'package:flutter/material.dart';

class Hmslider extends StatefulWidget {
  Hmslider({Key? key}) : super(key: key);

  @override
  _HmsliderState createState() => _HmsliderState();
}

class _HmsliderState extends State<Hmslider> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      alignment: Alignment.center,
      color: Colors.blue,
       child: Text("滑块",style: TextStyle(color: Colors.white,fontSize: 20),),
    );
  }
}