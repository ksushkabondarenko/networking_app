import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:networking_app/src/data/repository.dart';
import 'package:networking_app/src/pages/widgets/post_list_page.dart';

import 'src/pages/widgets/block/post_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'CURRENCY CONVERTER',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blueGrey,
        ),
        home: BlocProvider(
          create: (_) => PostBloc()..add(PostAppStarted()),
          child: const PostListPage(),
        ));
  }
}
