part of 'post_bloc.dart';

abstract class PostEvent {
  const PostEvent();
}

class PostAppStarted extends PostEvent {}
