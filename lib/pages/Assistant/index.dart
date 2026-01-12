import 'package:flutter/material.dart';

class AssistantView extends StatefulWidget {
  AssistantView({Key? key}) : super(key: key);

  @override
  _AssistantViewStateState createState() => _AssistantViewStateState();
}

class _AssistantViewStateState extends State<AssistantView> {     
  @override
  Widget build(BuildContext context) {
    return Center(
       child: Text("智能体"),
    );
  }
}