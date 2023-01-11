import 'package:networking_app/src/pages/widgets/block/post_bloc.dart';

enum PostStatus { initial, success, failure }

abstract class PostListViewContract {
  late PostStatus postStatus;

  void onSuccesPostResult();
  void onErrorPostResult();
}
