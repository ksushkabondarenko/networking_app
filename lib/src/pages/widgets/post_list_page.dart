import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'block/post_bloc.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({super.key});

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('CURRENCY CONVERTER')),
        body: BlocBuilder<PostBloc, PostState>(builder: (context, state) {
          switch (state.status) {
            case PostStatus.initial:
              return const Center(
                child: CircularProgressIndicator(),
              );
            case PostStatus.failure:
              return Center(
                child: Text("Error",
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: Colors.red)),
              );
            case PostStatus.success:
              return ListView.builder(
                itemCount: postList.length,
                itemBuilder: (context, index) {
                  return _buildPostItem(postList.posts[index]);
                },
              );
          }
        }));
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
                    '1 ${post.name}',
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 20.0,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '\$ ${(post.priceUsd).toStringAsFixed(2)}',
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
