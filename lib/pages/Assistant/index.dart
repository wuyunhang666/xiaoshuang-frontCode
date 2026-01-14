import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/components/Assistant/AsDesktop.dart';
import 'package:xiaoshuang_medical_assistant/components/Assistant/AsMainContent.dart';
import 'package:xiaoshuang_medical_assistant/components/Assistant/AsMobile.dart';

class AssistantView extends StatefulWidget {
  const AssistantView({super.key});

  @override
  State<AssistantView> createState() => _AssistantViewState();
}

class _AssistantViewState extends State<AssistantView> {

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Container(
      child: isMobile ? Column(
        children: [MobileSidebar(),MainContent()]) : Row(
        children: [DesktopSidebar(),MainContent()]),
    );
  }
}