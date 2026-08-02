import 'dart:convert';
import 'package:app_a/model/postmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart'as http;

//***************************************
// get request
// post request
//
//
//pub dev--> http, cashed_network_image


class MultiplePostScreen extends StatefulWidget {
  const MultiplePostScreen({super.key});

  @override
  State<MultiplePostScreen> createState() => _MultiplePostScreenState();
}

class _MultiplePostScreenState extends State<MultiplePostScreen> {

  Future<List<PostModel>>getPostmodel()async{
    String url ='https://jsonplaceholder.typicode.com/posts';
    http.Response response = await http.get(Uri.parse(url));
    if(response.statusCode==200){
      List<PostModel> posts = [];
      var jsonresponce = jsonDecode(response.body);
      for(var jeson in jsonresponce){
        PostModel postModel = PostModel.fromJson(jeson);
        posts.add(postModel);
      }
      await Future.delayed(const Duration(seconds: 3));
      return posts;

    }else{
      throw Exception('somthing went wrong');

    }
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PostModel>>(future: getPostmodel(),
        builder: (context, snapshot){
      if (snapshot.hasData){
        List<PostModel> posts = snapshot.data!;
        return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index){
              PostModel postModel = posts[index];
          return Card(
              child: Column(
                children: [
                  Text(postModel.title!, style: const TextStyle(fontSize: 16),),
                  const Divider(),
                  Text(postModel.body!, style: const TextStyle(fontSize: 12),),
                ],
              )
          );
        });
      }else if(snapshot.hasError){
        return const Center(child: Text('something went wrong'));
      }else{
        return const Center(child: SpinKitCircle(color: Colors.blueGrey,));
      }
        });
  }
}
