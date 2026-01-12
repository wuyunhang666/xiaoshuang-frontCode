import 'package:flutter/material.dart';

class MyView extends StatefulWidget {
  MyView({Key? key}) : super(key: key);

  @override
  _MyViewStateState createState() => _MyViewStateState();
}

class _MyViewStateState extends State<MyView> {     
  @override
  Widget build(BuildContext context) {
    return Center(
       child: Text("我的"),
    );
  }
}
