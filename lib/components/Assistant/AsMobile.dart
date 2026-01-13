import 'package:flutter/material.dart';

class MobileSidebar extends StatefulWidget {
  MobileSidebar({Key? key}) : super(key: key);

  @override
  _MobileSidebarState createState() => _MobileSidebarState();
}

class _MobileSidebarState extends State<MobileSidebar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF4F4F9),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
       child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          getSidebar(),
          SizedBox(width: 10),
          getNewChat()
        ],
       ),
    );
  }
}

Widget getSidebar(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Image.asset('assets/images/logo.png', width: 40, height: 40),
      SizedBox(width: 10),
      const Text('小双（医疗版）', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
    ],
  );
}

Widget getNewChat(){
  return ElevatedButton.icon(
    onPressed: () {},
    icon: Icon(Icons.add,size: 16),
    label: Text("新对话"),
  );
}