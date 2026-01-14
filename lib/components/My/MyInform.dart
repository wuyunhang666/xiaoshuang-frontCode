import 'package:flutter/material.dart';

class MyMainContent extends StatefulWidget {
  MyMainContent({Key? key}) : super(key: key);

  @override
  _MyMainContentState createState() => _MyMainContentState();
}

class _MyMainContentState extends State<MyMainContent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      color: Colors.blue,
       child: Column(
        children: [
          _getMobileContent(),
        ],
       ),
    );
  }
}

Widget _getMobileContent(){ 
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(80),
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset('lib/assets/MyImge.jpg', 
                            width: 160, height: 160, 
                            fit: BoxFit.contain,),
      ),
      SizedBox(height: 10),
      Text("Null", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      SizedBox(height: 10),
      Text("手机号:188****5995", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      SizedBox(height: 10),
      Text("邮箱:2054***565@qq.com", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    ],
  );
}