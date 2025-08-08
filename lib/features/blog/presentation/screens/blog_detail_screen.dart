import 'package:flutter/material.dart';
import 'package:bucc_app/features/blog/data/models/blog_model.dart';

class BlogDetailScreen extends StatelessWidget {
  final Blog blog;

  const BlogDetailScreen({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(blog.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              blog.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8.0),
            Text(
              'By ${blog.author.authorName ?? 'Unknown Author'}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 16.0),
            if (blog.featuredImage.isNotEmpty) Image.network(blog.featuredImage),
            const SizedBox(height: 16.0),
            ...blog.content.map((contentBlock) {
              if (contentBlock.type == 'paragraph') {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: RichText(
                    text: TextSpan(
                      children: contentBlock.content?.map((item) {
                            if (item.type == 'text') {
                              TextStyle style = DefaultTextStyle.of(context).style;
                              if (item.marks != null) {
                                for (var mark in item.marks!) {
                                  if (mark.type == 'bold') {
                                    style = style.copyWith(fontWeight: FontWeight.bold);
                                  } else if (mark.type == 'link') {
                                    style = style.copyWith(color: Colors.blue, decoration: TextDecoration.underline);
                                  }
                                }
                              }
                              return TextSpan(text: item.text, style: style);
                            }
                            return const TextSpan();
                          }).toList() ??
                          [],
                    ),
                  ),
                );
              } else if (contentBlock.type == 'heading') {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    contentBlock.content?.first.text ?? '',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                );
              } else if (contentBlock.type == 'image') {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: contentBlock.attrs?.src != null
                      ? Image.network(contentBlock.attrs!.src!)
                      : const SizedBox.shrink(),
                );
              } else if (contentBlock.type == 'hardBreak') {
                return const SizedBox(height: 8.0);
              } else if (contentBlock.type == 'youtube') {
                return const Text('YouTube video placeholder');
              } else if (contentBlock.type == 'orderedList') {
                return const Text('Ordered list placeholder');
              } else if (contentBlock.type == 'bulletList') {
                return const Text('Bullet list placeholder');
              } else if (contentBlock.type == 'codeBlock') {
                return const Text('Code block placeholder');
              } else if (contentBlock.type == 'blockquote') {
                return const Text('Blockquote placeholder');
              } else if (contentBlock.type == 'taskList') {
                return const Text('Task list placeholder');
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }
}