import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:rest_apis/post_moel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<PostModel> posts = [];

  // GET API
  Future<void> getApi() async {

    Uri uri = Uri.parse("https://jsonplaceholder.typicode.com/posts");

    Response response = await get(uri);

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      posts = data.map((e) => PostModel.fromJson(e)).toList();

      debugPrint("GET SUCCESS");

    } else {
      debugPrint("GET Error: ${response.statusCode}");
    }
  }

  // POST API
  Future<void> postApi() async {

    Uri uri = Uri.parse("https://jsonplaceholder.typicode.com/posts");

    Response response = await post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": "First Post",
        "body": "This is my first post",
        "userId": 1,
      }),
    );

    if (response.statusCode == 201) {

      final data = PostModel.fromJson(jsonDecode(response.body));

      debugPrint("POST: ${data.title}");

    } else {
      debugPrint("POST Error: ${response.statusCode}");
    }
  }

  // PUT API
  Future<void> updateApi() async {

    Uri uri = Uri.parse("https://jsonplaceholder.typicode.com/posts/8");

    Response response = await put(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": 8,
        "title": "Updated Title",
        "body": "Updated Body",
        "userId": 1,
      }),
    );

    if (response.statusCode == 200) {

      final data = PostModel.fromJson(jsonDecode(response.body));

      debugPrint("PUT: ${data.title}");

    } else {
      debugPrint("PUT Error: ${response.statusCode}");
    }
  }

  // PATCH API
  Future<void> patchApi() async {

    Uri uri = Uri.parse("https://jsonplaceholder.typicode.com/posts/8");

    Response response = await patch(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": "Patched Title Only"
      }),
    );

    if (response.statusCode == 200) {

      final data = PostModel.fromJson(jsonDecode(response.body));

      debugPrint("PATCH: ${data.title}");

    } else {
      debugPrint("PATCH Error: ${response.statusCode}");
    }
  }

  // DELETE API
  Future<void> deleteApi() async {

    Uri uri = Uri.parse("https://jsonplaceholder.typicode.com/posts/10");

    Response response = await delete(uri);

    if (response.statusCode == 200) {

      debugPrint("DELETE SUCCESS");

    } else {
      debugPrint("DELETE Error: ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All API + Model"),
        backgroundColor: Colors.purple,
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () async {
              await getApi();
              setState(() {});
            },
            child: const Text("GET API"),
          ),

          ElevatedButton(
            onPressed: () async {
              await postApi();
            },
            child: const Text("POST API"),
          ),

          ElevatedButton(
            onPressed: () async {
              await updateApi();
            },
            child: const Text("PUT API"),
          ),

          ElevatedButton(
            onPressed: () async {
              await patchApi();
            },
            child: const Text("PATCH API"),
          ),

          ElevatedButton(
            onPressed: () async {
              await deleteApi();
            },
            child: const Text("DELETE API"),
          ),

          const SizedBox(height: 20),

          // Show GET Data
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(posts[index].title),
                  subtitle: Text(posts[index].body),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}