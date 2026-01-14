import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:xiaoshuang_medical_assistant/components/Assistant/AsLoadingDots.dart';
import 'package:xiaoshuang_medical_assistant/utils/UuidUtils.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/Assistant.dart';

class MainContent extends StatefulWidget {
  
  const MainContent({Key? key,}) : super(key: key);

  @override
  _MainContentState createState() => _MainContentState();
}

class _MainContentState extends State<MainContent> {
  final TextEditingController inputController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  String? uuid;
  final List<ChatMessage> messages = [];
  bool isSending = false;

  @override
  initState(){
    super.initState();
    uuid = UuidUtils.initUUID().toString();
    setState((){});
    // 初始发送"你好"
    _hello();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
        // 消息列表
        _getChatList(),
        // 输入框区域
        _getInput(),
        ],
      )
    );
  }

  Widget _getChatList(){
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE0E0E0)),
          borderRadius: BorderRadius.circular(4),
            color: Colors.white,
          ),
          child: ListView.builder(
            controller: scrollController,
            itemCount: messages.length,
            itemBuilder: (context, index) => _buildMessageItem(messages[index], context),
          ),
      ),
    );
  }

  Widget _getInput(){
     return Row(
      children: [
        Expanded(
          child: TextField(
            controller: inputController,
            decoration: const InputDecoration(
              hintText: '请输入消息',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _sendMessage(), // 回车发送
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: isSending ? null : () => _sendMessage(),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          child: const Text('发送'),
        ),
      ],
     );
  }

  // 滚动到底部
  void _scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  Widget _buildMessageItem(ChatMessage message, BuildContext context) {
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

  // 初始发送"你好"
  void _hello() {
    _sendRequest("你好");
  }

  // 发送消息按钮/回车触发
  void _sendMessage() {
    final message = inputController.text.trim();
    if (message.isNotEmpty) {
      _sendRequest(message);
      inputController.clear();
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
      '/api/xiaoshuang/chat',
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

  // 转换特殊字符（适配 HTML 渲染）
  String _convertStreamOutput(String output) {
    return output
        .replaceAll('\n', '<br>')
        .replaceAll('\t', '&nbsp;&nbsp;&nbsp;&nbsp;')
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;');
  }
}