import 'package:networking_app/src/data/repository.dart';
import 'package:networking_app/src/data/source/remote/post_list.dart';

abstract class PostListViewContract {
  void onSuccesPostResult();
  void onErrorPostResult();
}

class PostListPresenter {
  final PostListViewContract _view;
  late Repository _repository;
  late PostList postList;

  PostListPresenter(this._view) {
    _repository = Repository();
  }

  Future<void> loadContacts() async {
    try {
      postList = await _repository.fetchPosts();
      return _view.onSuccesPostResult();
    } catch (error) {
      _view.onErrorPostResult();
    }
  }
}
