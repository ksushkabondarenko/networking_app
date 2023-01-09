import 'dart:convert';

import 'package:networking_app/src/data/source/remote/model/fact_model.dart';

class PostList {
  final List<Post> posts = [];
  int length = 0;
  PostList.fromJson(List<dynamic> jsonItems) {
    for (var jsonItem in jsonItems) {
      length += 1;
      posts.add(Post.fromJson(jsonItem));
    }
  }
}
