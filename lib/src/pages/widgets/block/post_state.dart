part of 'post_bloc.dart';

enum PostStatus { initial, success, failure }

class PostState {
  const PostState({
    this.status = PostStatus.initial,
  });
  final PostStatus status;
}
