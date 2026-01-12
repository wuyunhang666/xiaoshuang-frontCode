import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/pages/Login/index.dart';
import 'package:xiaoshuang_medical_assistant/pages/Mian/index.dart';

Widget getRootWidget(){
  return MaterialApp(
    title: '命名路由',
    initialRoute: '/',
    routes: getRootRoutes(),
    
  );
}

Map<String, Widget Function(BuildContext)> getRootRoutes(){
  return {
    '/':(context) => MainPage(),
    '/login':(context) => LoginPage(),
  };
}