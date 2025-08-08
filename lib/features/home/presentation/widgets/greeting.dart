import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

String _getLastName(String? fullName) {
  if (fullName == null || fullName.trim().isEmpty) return '';
  final parts = fullName.trim().split(' ');
  return parts.isNotEmpty ? parts.last : '';
}

class GreetingWithQuote extends StatefulWidget {
  final String? userName;
  final String? avatarUrl;

  const GreetingWithQuote({super.key, this.userName, this.avatarUrl});

  @override
  State<GreetingWithQuote> createState() => _GreetingWithQuoteState();
}

class _GreetingWithQuoteState extends State<GreetingWithQuote> {
  final Dio dio = Dio();

  Future<Map<String, String>> fetchQuote() async {
    try {
      final response = await dio.get(
        'https://api.realinspire.live/v1/quotes/random',
      );
      if (response.statusCode == 200 &&
          response.data is List &&
          response.data.isNotEmpty) {
        final quoteData = response.data[0];
        return {
          'content': quoteData['content'] ?? '',
          'author': quoteData['author'] ?? '',
        };
      }
    } catch (e) {
      // print(e); // optionally log error
    }
    // fallback quote if API call fails
    return {
      'content': 'The only way to do great work is to love what you do.',
      'author': 'Steve Jobs',
    };
  }

  String getGreeting() {
    final now = DateTime.now();
    if (now.hour >= 5 && now.hour < 12) {
      return 'Good Morning';
    } else if (now.hour >= 12 && now.hour < 17) {
      return 'Good Afternoon';
    } else if (now.hour >= 17 && now.hour < 21) {
      return 'Good Evening';
    } else {
      return 'Good Night';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${getGreeting()}, ${_getLastName(widget.userName) ?? ''}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            CircleAvatar(
              radius: 24,
              backgroundImage: widget.avatarUrl != null
                  ? NetworkImage(widget.avatarUrl!)
                  : null,
              child: widget.avatarUrl == null
                  ? const Icon(Icons.person, size: 30)
                  : null,
            ),
          ],
        ),
        const SizedBox(height: 12),
        FutureBuilder<Map<String, String>>(
          future: fetchQuote(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                color: Colors.blue.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              );
            } else if (snapshot.hasError) {
              return Text('Failed to load quote');
            } else {
              final quote = snapshot.data?['content'] ?? '';
              final author = snapshot.data?['author'] ?? '';
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '“$quote”',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: Colors.blue.shade900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '- $author',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
