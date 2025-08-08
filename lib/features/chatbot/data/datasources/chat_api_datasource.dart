import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:bucc_app/core/constants/api_constants.dart';

class ChatApiDataSource {
  final Dio dio;

  ChatApiDataSource(this.dio);

  Stream<String> streamChatResponse(String message) async* {
    final requestBody = {
      "messages": [
        {"role": "user", "content": message},
      ],
    };

    final response = await dio.post<ResponseBody>(
      '${ApiConstants.aiBaseUrl}/api/chat',
      data: jsonEncode(requestBody),
      options: Options(
        responseType: ResponseType.stream,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    final stream = response.data!.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());

    await for (final line in stream) {
      if (line.startsWith('0:')) {
        yield line.substring(2);
      }
    }
  }
}
