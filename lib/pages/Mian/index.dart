import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/pages/Assistant/index.dart';
import 'package:xiaoshuang_medical_assistant/pages/Home/index.dart';
import 'package:xiaoshuang_medical_assistant/pages/My/index.dart';

class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  final List<Map<String,String>> _typelist = [
    {
      'icon':'lib/assets/ic_public_home_normal.png',
      'icon_active':'lib/assets/ic_public_home_active.png',
      'title':'首页'
    },
    {
      'icon':'lib/assets/ic_public_chat_normal.png',
      'icon_active':'lib/assets/ic_public_chat_active.png',
      'title':'智能体'
    },
    {
      'icon':'lib/assets/ic_public_my_normal.png',
      'icon_active':'lib/assets/ic_public_my_active.png',
      'title':'我的'
    }
  ];

  int _currentIndex = 0;

  List<BottomNavigationBarItem> _getBottomNavigationBarItem(){
    return List.generate(_typelist.length, (index) {
      return BottomNavigationBarItem(
        icon: Image.asset(_typelist[index]['icon']! , width: 30,height: 30),
        activeIcon: Image.asset(_typelist[index]['icon_active']!, width: 30,height: 30),
        label: _typelist[index]['title']
      );
    });
  }

  List<Widget> _getChildren(){
    return [HomeView(),AssistantView(),MyView()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: IndexedStack(
          alignment: Alignment.center,
          index: _currentIndex,
          children: _getChildren(),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        showUnselectedLabels: false ,
        selectedItemColor: Colors.black,
        onTap: (index){
          _currentIndex = index;
          setState(() {});
        },
        currentIndex: _currentIndex,
        items: _getBottomNavigationBarItem(),
      ),
    );
  }
}