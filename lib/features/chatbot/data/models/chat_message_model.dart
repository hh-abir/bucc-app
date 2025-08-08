import '../../domain/entities/chat_message.dart';

class ChatMessageModel extends ChatMessage {
  ChatMessageModel({required super.text, required super.isUser});

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(text: json['text'], isUser: json['isUser']);
  }

  Map<String, dynamic> toJson() => {'text': text, 'isUser': isUser};
}
