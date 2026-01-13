import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/Assistant.dart';



class AssistantView extends StatefulWidget {
  const AssistantView({super.key});

  @override
  State<AssistantView> createState() => _AssistantViewState();
}

class _AssistantViewState extends State<AssistantView> {
  final ScrollController _scrollController = ScrollController();
  bool isSending = false;
  String? uuid;
  final TextEditingController _inputController = TextEditingController();
  List<ChatMessage> messages = [];

  @override
  void initState() {
    super.initState();
    _initUUID();
    _hello();
    // 监听消息变化，自动滚动到底部
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _inputController.dispose();
    super.dispose();
  }

  // 滚动到底部
  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  // 初始发送"你好"
  void _hello() {
    _sendRequest("你好");
  }

  // 发送消息按钮/回车触发
  void _sendMessage() {
    final message = _inputController.text.trim();
    if (message.isNotEmpty) {
      _sendRequest(message);
      _inputController.clear();
    }
  }

  // 处理网络请求（流式响应）
  Future<void> _sendRequest(String message) async {
    setState(() => isSending = true);

    // 添加用户消息（跳过初始的"你好"）
    if (messages.isNotEmpty) {
      setState(() {
        messages.add(ChatMessage(
          isUser: true,
          content: message,
          isTyping: false,
          isThinking: false,
        ));
      });
    }

    // 添加机器人加载消息
    setState(() {
      messages.add(ChatMessage(
        isUser: false,
        content: "",
        isTyping: true,
        isThinking: false,
      ));
    });
    _scrollToBottom();

    try {
      final dio = Dio();
      // 发起流式 POST 请求
      final response = await dio.post(
        'http://localhost:8080/xiaoshuang/chat',
        data: {
          "memoryId": uuid,
          "message": message,
        },
        options: Options(
          responseType: ResponseType.stream, // 流式响应
        ),
      );

      // 处理流式数据
      final stream = response.data.stream;
      final transformer = utf8.decoder;
      String fullText = "";

      await for (final chunk in stream.transform(transformer)) {
        fullText += chunk;
        // 增量更新最后一条机器人消息
        setState(() {
          messages.last.content = _convertStreamOutput(fullText);
        });
        _scrollToBottom();
      }

      // 流结束后隐藏加载动画
      setState(() {
        messages.last = ChatMessage(
          isUser: false,
          content: messages.last.content,
          isTyping: false,
          isThinking: false,
        );
        isSending = false;
      });
    } catch (error) {
      debugPrint('流式请求错误: $error');
      setState(() {
        messages.last = ChatMessage(
          isUser: false,
          content: "请求失败，请重试",
          isTyping: false,
          isThinking: false,
        );
        isSending = false;
      });
    }
    _scrollToBottom();
  }

  // 初始化 UUID
  Future<void> _initUUID() async {
    final prefs = await SharedPreferences.getInstance();
    String? storedUUID = prefs.getString('user_uuid');

    if (storedUUID == null) {
      final uuidV4 = const Uuid().v4();
      storedUUID = _uuidToNumber(uuidV4).toString();
      await prefs.setString('user_uuid', storedUUID);
    }

    setState(() => uuid = storedUUID);
  }

  // UUID 转数字（与原逻辑一致）
  int _uuidToNumber(String uuid) {
    int number = 0;
    for (int i = 0; i < uuid.length && i < 6; i++) {
      final hexValue = uuid[i];
      number = number * 16 + (int.tryParse(hexValue, radix: 16) ?? 0);
    }
    return number % 1000000;
  }

  // 转换特殊字符（适配 HTML 渲染）
  String _convertStreamOutput(String output) {
    return output
        .replaceAll('\n', '<br>')
        .replaceAll('\t', '&nbsp;&nbsp;&nbsp;&nbsp;')
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;');
  }

  // 新会话逻辑
  Future<void> _newChat() async {
    debugPrint('开始新会话');
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_uuid');
    // 重置状态 + 重新初始化
    setState(() {
      messages.clear();
      uuid = null;
    });
    _initUUID();
    _hello();
  }

  // 单个消息项渲染
  Widget _buildMessageItem(ChatMessage message) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: message.isUser ? const Color(0xFFE1F5FE) : const Color(0xFFF1F8E9),
        borderRadius: BorderRadius.circular(4),
      ),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * (message.isUser ? 0.7 : 1.0),
      ),
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            const Icon(Icons.android, size: 20, color: Colors.grey),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                HtmlWidget(
                  message.content,
                  textStyle: const TextStyle(fontSize: 14),
                ),
                if (message.isTyping) const LoadingDots(),
              ],
            ),
          ),
          if (message.isUser) ...[
            const SizedBox(width: 10),
            const Icon(Icons.person, size: 20, color: Colors.grey),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;

    return Scaffold(
      body: Container(
        height: double.infinity,
        child: isMobile
            ? // 移动端：列布局
            Column(
                children: [
                  // 移动端侧边栏（顶部栏）
                  Container(
                    width: double.infinity,
                    color: const Color(0xFFF4F4F9),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'lib/assets/logo.png',
                              width: 40,
                              height: 40,
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              '小双（医疗版）',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: _newChat,
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('新会话'),
                        ),
                      ],
                    ),
                  ),
                  // 主内容区
                  Expanded(
                    child: _buildMainContent(),
                  ),
                ],
              )
            : // 桌面端：行布局
            Row(
                children: [
                  // 桌面端侧边栏
                  Container(
                    width: 200,
                    color: const Color(0xFFF4F4F9),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Column(
                          children: [
                            Image.asset(
                              'lib/assets/logo.png',
                              width: 160,
                              height: 160,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              '小双（医疗版）',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _newChat,
                            icon: const Icon(Icons.add),
                            label: const Text('新会话'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 主内容区
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, bottom: 10),
                      child: _buildMainContent(),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // 主内容区（消息列表 + 输入框）
  Widget _buildMainContent() {
    return Column(
      children: [
        // 消息列表
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE0E0E0)),
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            ),
            child: ListView.builder(
              controller: _scrollController,
              itemCount: messages.length,
              itemBuilder: (context, index) => _buildMessageItem(messages[index]),
            ),
          ),
        ),
        // 输入框区域
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _inputController,
                decoration: const InputDecoration(
                  hintText: '请输入消息',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _sendMessage(), // 回车发送
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: isSending ? null : _sendMessage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('发送'),
            ),
          ],
        ),
      ],
    );
  }
}

// 加载动画（点点效果）
class LoadingDots extends StatefulWidget {
  const LoadingDots({super.key});

  @override
  State<LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<LoadingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    // 两个点的动画（延迟 0.6s）
    _animations = [
      Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.0, 1.0, curve: Curves.easeInOut),
        ),
      ),
      Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
        ),
      ),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < _animations.length; i++)
          AnimatedBuilder(
            animation: _animations[i],
            builder: (context, child) => Opacity(
              opacity: _animations[i].value * 0.6 + 0.4, // 透明度 0.4~1.0
              child: Container(
                margin: const EdgeInsets.only(left: 5),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(4),
                ),
                transform: Matrix4.identity()..scale(_animations[i].value), // 缩放 0.6~1.0
              ),
            ),
          ),
      ],
    );
  }
}