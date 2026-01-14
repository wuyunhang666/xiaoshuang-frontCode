import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/components/My/MyInform.dart';

class MyView extends StatefulWidget {
  MyView({Key? key}) : super(key: key);

  @override
  _MyViewStateState createState() => _MyViewStateState();
}

class _MyViewStateState extends State<MyView> {    
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Container(
      margin: EdgeInsets.all(10),
      width: double.infinity,
      color: Colors.red[200],
      child: isMobile ? MyMainContent() : Column(
        children: [
        MyMainContent(),
        Text('2'),
        Text('3'),
        ],
      )
    );
  }
}
