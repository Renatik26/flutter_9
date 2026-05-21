
import 'package:flutter/material.dart';
import 'package:elementary/elementary.dart';
import '../view_model/posts_wm.dart';

class PostsScreen extends ElementaryWidget<PostsWM> {
  const PostsScreen({super.key});

  @override
  Widget build(PostsWM wm) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MVVM + Elementary"),
      ),

      body: wm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: wm.posts.length,
              itemBuilder: (context, index) {
                final post = wm.posts[index];

                return Card(
                  child: ListTile(
                    leading: Text(post.id.toString()),
                    title: Text(post.title),
                    subtitle: Text(post.body),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: wm.loadPosts,
        child: const Icon(Icons.download),
      ),
    );
  }
}

