import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bucc_app/features/blog/data/models/blog_model.dart';
import 'package:dio/dio.dart';

class BlogListScreen extends StatefulWidget {
  const BlogListScreen({super.key});

  @override
  State<BlogListScreen> createState() => _BlogListScreenState();
}

class _BlogListScreenState extends State<BlogListScreen> {
  List<Blog> _blogs = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchBlogs();
  }

  Future<void> _fetchBlogs() async {
    try {
      final dio = Dio();
      final response = await dio.get(
        'https://www.bracucc.org/api/blog?publicView=true',
      );

      if (response.statusCode == 200) {
        final List<dynamic> blogJsonList = response.data;
        setState(() {
          _blogs = blogJsonList.map((json) => Blog.fromJson(json)).toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Failed to load blogs: ${response.statusCode}';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blogs')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(child: Text(_error!))
          : ListView.builder(
              itemCount: _blogs.length,
              itemBuilder: (context, index) {
                final blog = _blogs[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Image.network(
                      blog.featuredImage,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                    title: Text(blog.title),
                    subtitle: Text(blog.description),
                    onTap: () {
                      context.push('/blogs/${blog.id}', extra: blog);
                    },
                  ),
                );
              },
            ),
    );
  }
}
