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
                    return GestureDetector(
                      onTap: () {
                        context.push('/blogs/${blog.id}', extra: blog);
                      },
                      child: Card(
                        margin: const EdgeInsets.all(8.0),
                        clipBehavior: Clip.antiAlias, // Ensures content is clipped to card shape
                        child: SizedBox(
                          height: 200, // Fixed height for the card
                          child: Stack(
                            children: [
                              // Background Image
                              Positioned.fill(
                                child: Image.network(
                                  blog.featuredImage,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image)),
                                ),
                              ),
                              // Black Overlay
                              Positioned.fill(
                                child: Container(
                                  color: Colors.black.withAlpha((255 * 0.5).round()), // 50% black overlay
                                ),
                              ),
                              // Blog Details
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        blog.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        blog.description,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}