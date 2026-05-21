
import 'package:dio/dio.dart';
import '../model/post.dart';

class PostService {
  final Dio dio = Dio();

  Future<List<Post>> fetchPosts() async {
    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );

    return (response.data as List)
        .map((e) => Post.fromJson(e))
        .toList();
  }
}

