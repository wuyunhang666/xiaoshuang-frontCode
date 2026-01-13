class ChatMessage {
  final bool isUser;
  String content;
  final bool isTyping;
  final bool isThinking;

  ChatMessage({
    required this.isUser,
    required this.content,
    required this.isTyping,
    required this.isThinking,
  });
}