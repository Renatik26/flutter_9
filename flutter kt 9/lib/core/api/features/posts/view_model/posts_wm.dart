
import 'package:elementary/elementary.dart';
import '../model/post.dart';
import '../service/post_service.dart';

class PostsWM extends WidgetModel {
  final PostService _service = PostService();

  List<Post> posts = [];
  bool isLoading = false;

  Future<void> loadPosts() async {
    isLoading = true;
    notifyListeners();

    posts = await _service.fetchPosts();

    isLoading = false;
    notifyListeners();
  }
}
