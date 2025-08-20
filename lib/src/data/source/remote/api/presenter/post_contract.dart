enum PostStatus { initial, success, failure }

abstract class PostListViewContract {
  late PostStatus postStatus;

  void onSuccesPostResult();
  void onErrorPostResult();
}
