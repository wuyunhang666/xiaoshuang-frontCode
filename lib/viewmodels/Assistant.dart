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

  // 从JSON转换（适配后端返回格式）
  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    bool isUser = json['type'] == 'user';
    String content = json['content']?['text'] ?? json['content'] ?? '';
    
    return ChatMessage(
      isUser: isUser,
      content: content,
      isTyping: json['isTyping'] ?? false,
      isThinking: json['isThinking'] ?? false,
    );
  }

  // 复制方法（用于更新消息内容）
  ChatMessage copyWith({
    bool? isUser,
    String? content,
    bool? isTyping,
    bool? isThinking,
  }) {
    return ChatMessage(
      isUser: isUser ?? this.isUser,
      content: content ?? this.content,
      isTyping: isTyping ?? this.isTyping,
      isThinking: isThinking ?? this.isThinking,
    );
  }
}