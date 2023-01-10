import 'package:flutter/material.dart';
import 'package:networking_app/src/data/repository.dart';
import 'package:networking_app/src/data/source/remote/api/presenter/post_presenter.dart';
import 'package:networking_app/src/data/source/remote/post_list.dart';

class PostPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("CURRENCY CONVERTER"),
        ),
        body: PostList());
  }
}

class PostList extends StatefulWidget {
  const PostList({Key? key}) : super(key: key);

  @override
  _PostListState createState() => _PostListState();
}

class _PostListState extends State<PostList> implements PostListViewContract {
  late PostListPresenter _presenter;
  late bool _isSearching;
  late bool _isError;

  @override
  void initState() {
    super.initState();
    _isSearching = true;
    _isError = false;
    _presenter.loadContacts();
  }

  _PostListState() {
    _presenter = PostListPresenter(this);
  }

  @override
  void onErrorPostResult() {
    setState(() {
      _isSearching = false;
      _isError = true;
    });
  }

  @override
  void onSuccesPostResult() {
    setState(() {
      _isError = false;
      _isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isSearching) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    } else if (_isError) {
      return Center(
        child: Text("Error",
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headline4
                ?.copyWith(color: Colors.red)),
      );
    } else {
      return ListView.builder(
        itemCount: _presenter.postList.length,
        itemBuilder: (context, index) {
          return _buildPostItem(_presenter.postList.posts[index]);
        },
      );
    }
  }

  Widget _buildPostItem(dynamic post) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 0),
        child: Card(
          color: Colors.blueGrey,
          elevation: 5.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 18.0, horizontal: 15.0),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '1 ' + post.name,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 20.0,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '\$' + (post.priceUsd).toStringAsFixed(2),
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 20.0,
                      color: Colors.white,
                    ),
                  ),
                ]),
          ),
        ));
  }
}
