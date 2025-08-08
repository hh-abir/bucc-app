import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_api_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatApiDataSource apiDataSource;

  ChatRepositoryImpl(this.apiDataSource);

  @override
  Stream<String> sendMessage(String message) {
    return apiDataSource.streamChatResponse(message);
  }
}
