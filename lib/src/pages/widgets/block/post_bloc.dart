import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:networking_app/src/data/repository.dart';
import 'package:networking_app/src/data/source/remote/post_list.dart';

part 'post_event.dart';
part 'post_state.dart';

late final PostList postList;

class PostBloc extends Bloc<PostEvent, PostState> {
  final Repository _repository = Repository();

  PostBloc() : super(const PostState()) {
    on<PostAppStarted>(_onPostAppStarted);
  }

  Future<void> _onPostAppStarted(
      PostAppStarted event, Emitter<PostState> emit) async {
    try {
      postList = await _repository.fetchPosts();
      return emit(const PostState(
        status: PostStatus.success,
      ));
    } catch (error) {
      return emit(const PostState(
        status: PostStatus.failure,
      ));
    }
  }
}
