import 'dart:convert';

import 'package:networking_app/src/data/source/remote/model/fact_model.dart';

class PostList {
  final List<Post> posts = [];
  PostList.fromJson(List<dynamic> jsonItems) {
    for (var jsonItem in jsonItems) {
      posts.add(Post.fromJson(jsonItem));
    }
  }
}
