import 'package:bucc_app/features/chatbot/domain/usecase/send_message_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/chat_message.dart';
import 'providers.dart'; // Keep this import

part 'chat_notifier.g.dart';

@riverpod
class ChatNotifier extends _$ChatNotifier {
  late final SendMessageUseCase useCase;

  final String systemPrompt = '''
You are Nimbus, a cheerful chatbot for BUCC (BRAC University Computer Club). Use up-to-date 2025 knowledge and the websearch tool. Stay positive and respectful. Note: BUCC's R&D dept was created in 2024.
''';

  @override
  List<ChatMessage> build() {
    useCase = ref.read(sendMessageUseCaseProvider);

    return [
      ChatMessage(
        text:
            "Hey there! I'm Nimbus, your go-to chatbot from the BRAC University Computer Club (BUCC)! 🤖✨ Got questions? I've got answers! Whether it's about our club's awesome events, real time campus updates, or just random BUCC fun facts, hit me up! I'm here to make your life easier and a little more fun. 😎🎉 Ask away! 🚀",
        isUser: false,
      ),
    ];
  }

  Future<void> sendMessage(String message) async {
    final fullMessage = "$systemPrompt\nUser: $message";

    state = [...state, ChatMessage(text: message, isUser: true)];
    state = [...state, ChatMessage(text: '', isUser: false)];

    String botResponse = '';

    await for (final chunk in useCase(fullMessage)) {
      botResponse += chunk;
      final cleaned = _cleanBotResponse(botResponse);

      state = [
        ...state.sublist(0, state.length - 1),
        ChatMessage(text: cleaned, isUser: false),
      ];
    }
  }

  String _cleanBotResponse(String raw) {
    return raw
        .replaceAll(r'\"', '"')
        .replaceAll(r'""', '"')
        .replaceAll(r'\n', '\n')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
