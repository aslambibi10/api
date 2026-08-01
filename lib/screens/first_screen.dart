import 'dart:convert';

import 'package:app_a/model/postmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:http/http.dart' as http;
//**************************************
// api's request hamare pass hoti ha
//-->pop , patch , delete, get, post
//-> post means wen you upload data on server-- saving data on server
//--> get means --- get data from server
//**************************************
class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {


  // yh ham ny function banaya ha jes me ham api ko call karengy
  Future <PostModel>getSinglePost()async{
    String url ='https://jsonplaceholder.typicode.com/posts/1';
   try{
     //1. api call
     // http.get(Uri.parse(url));
     //2. response--> api call ki thi jo response aya usko save karo
     http.Response response = await http.get(Uri.parse(url));
     if(response.statusCode==200){
       var jsonResponce = jsonDecode(response.body);//responce body store hoyi


       //convert into PostModel
       PostModel postModel = PostModel.fromJson(jsonResponce);// convert hoyi
       //return
       await Future.delayed(const Duration(seconds: 1));
       return postModel;// is object ko return kia
     }else{
       throw Exception('Something went wrong');
     }
     //2. response
   }catch (e){
     throw Exception('Failed to load post: $e');
   }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('api Screen'),

      ),
      body: FutureBuilder<PostModel>(future: getSinglePost(), builder: (context, snapshot){

        if(snapshot.hasData){
          PostModel postModel = snapshot.data!;


        return Card(
          child: Column(
            children: [
              Text(postModel.title!, style: const TextStyle(fontSize: 16),),
              const Divider(),
              Text(postModel.body!, style: const TextStyle(fontSize: 12),),
            ],
          ),
        );
        }else if(snapshot.hasError){
          return const Center(child: Text('something went wrong'));
        }else{
          return const Center(child: SpinKitCircle(color: Colors.blueGrey,));
        }
      }),

    );
  }
}