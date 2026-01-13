// import 'package:flutter/material.dart';

// class MainContent extends StatefulWidget {
//   MainContent({Key? key}) : super(key: key);

//   @override
//   _MainContentState createState() => _MainContentState();
// }

// class _MainContentState extends State<MainContent> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 消息列表
//         _getChatList(),
//         // 输入框区域
//         _getInput(),
//       ],
//     );
//   }
// }

// Widget _getChatList(){
//   return Expanded(
//     child: Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         border: Border.all(color: const Color(0xFFE0E0E0)),
//         borderRadius: BorderRadius.circular(4),
//         color: Colors.white,
//       ),
//       child: ListView.builder(
//         controller: _scrollController,
//         itemCount: messages.length,
//         itemBuilder: (context, index) => _buildMessageItem(messages[index]),
//       ),
//     ),
//   );
// }

// Widget _getInput(){
//    return Row(
//     children: [
//       Expanded(
//         child: TextField(
//           controller: _inputController,
//           decoration: const InputDecoration(
//             hintText: '请输入消息',
//             border: OutlineInputBorder(),
//           ),
//           onSubmitted: (_) => _sendMessage(), // 回车发送
//         ),
//       ),
//       const SizedBox(width: 10),
//       ElevatedButton(
//         onPressed: isSending ? null : _sendMessage,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.blue,
//           foregroundColor: Colors.white,
//         ),
//         child: const Text('发送'),
//       ),
//     ],
//    );
// }