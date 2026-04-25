import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  postpage(),
    );
  }
}

class postpage extends StatefulWidget {
   postpage({super.key});

  @override
  State<postpage> createState() => _postpageState();
}

class _postpageState extends State<postpage> {

  List posts= [];
  @override
  void initState() {
    super.initState();
    fetchposts();
  }
  void fetchposts() async{
    try{
      var response= await Dio().get("https://jsonplaceholder.typicode.com/posts");
      setState(() {
        posts= response.data;
      });
    } catch (e) {
      print("Error $e");
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(backgroundColor: Colors.green,
        title: Center(child: Text("Posts", style: TextStyle(fontWeight: FontWeight.bold),))
      ), body: ListView.builder(itemCount: posts.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
             title: Text(posts[index]['title'], style: TextStyle(fontWeight: FontWeight.bold),),
             subtitle: Text(posts[index]['body']),
             leading: CircleAvatar(
             child: Text(posts[index]['id'].toString()),
),
            ),
          );
        },),
    );
  }
}