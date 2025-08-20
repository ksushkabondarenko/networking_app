import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:networking_app/src/data/source/remote/post_list.dart';

const apiKey = '52c3ea28-5bc1-43ee-bde6-6e12a5099df8';

class Repository {
  Future<PostList> fetchPosts() async {
    final url = Uri.parse("https://rest.coinapi.io/v1/assets?apikey=$apiKey");
    http.Response response = await http.get(url);
    if (response.statusCode == 200) {
      return PostList.fromJson(json.decode(response.body));
    } else {
      throw Exception("failed request - ${response.body}");
    }
  }
}
