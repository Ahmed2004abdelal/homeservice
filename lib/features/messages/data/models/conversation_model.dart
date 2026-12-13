class ChatMessageModel {
  const ChatMessageModel({
    required this.id,
    required this.text,
    required this.timeLabel,
    required this.isMine,
  });

  final String id;
  final String text;
  final String timeLabel;
  final bool isMine;
}

class ConversationModel {
  const ConversationModel({
    required this.id,
    required this.providerName,
    required this.providerImagePath,
    required this.serviceTitle,
    required this.timeLabel,
    required this.unreadCount,
    required this.messages,
  });

  final String id;
  final String providerName;
  final String providerImagePath;
  final String serviceTitle;
  final String timeLabel;
  final int unreadCount;
  final List<ChatMessageModel> messages;

  String get lastMessage => messages.isEmpty ? '' : messages.last.text;
}
