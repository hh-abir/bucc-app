import 'package:bucc_app/features/chatbot/data/repositiories/chat_repository_impl.dart';
import 'package:bucc_app/features/chatbot/domain/usecase/send_message_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../../data/datasources/chat_api_datasource.dart';
import '../../domain/repositories/chat_repository.dart';

// Dio provider
final dioProvider = Provider<Dio>((ref) => Dio());

// Data source provider
final chatApiDataSourceProvider = Provider<ChatApiDataSource>((ref) {
  final dio = ref.read(dioProvider);
  return ChatApiDataSource(dio);
});

// Repository provider
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final dataSource = ref.read(chatApiDataSourceProvider);
  return ChatRepositoryImpl(dataSource);
});

// Use case provider
final sendMessageUseCaseProvider = Provider<SendMessageUseCase>((ref) {
  final repository = ref.read(chatRepositoryProvider);
  return SendMessageUseCase(repository);
});
