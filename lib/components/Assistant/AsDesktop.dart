import 'package:flutter/material.dart';

class DesktopSidebar extends StatefulWidget {
  DesktopSidebar({Key? key}) : super(key: key);

  @override
  _DesktopSidebarState createState() => _DesktopSidebarState();
}

class _DesktopSidebarState extends State<DesktopSidebar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      color: const Color(0xFFF4F4F9),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          getSidebar(),
          SizedBox(height: 20),
          getNewChat(),
        ],
      ),
    );
  }
}

Widget getSidebar(){
  return Column(
    children: [
      Image.asset('assets/images/logo.png', width: 160, height: 160),
      SizedBox(height: 10),
      Text('小双（医疗版）', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
    ],
  );
}

Widget getNewChat(){
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(Icons.add,size: 16),
      label: Text("新对话"),
    ),
  );
}