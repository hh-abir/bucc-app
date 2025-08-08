import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BlogListScreen extends StatelessWidget {
  const BlogListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blogs'),
      ),
      body: ListView.builder(
        itemCount: 10, // Placeholder for number of blogs
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text('Blog Post ${index + 1}'),
              subtitle: const Text('Short description of the blog post.'),
              onTap: () {
                context.push('/blogs/${index + 1}'); // Navigate to blog detail
              },
            ),
          );
        },
      ),
    );
  }
}
