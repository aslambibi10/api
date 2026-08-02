import 'dart:convert';

import 'package:app_a/model/shopingmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart'as http;

class SingleProductScreen extends StatefulWidget {
  const SingleProductScreen({super.key});

  @override
  State<SingleProductScreen> createState() => _SingleProductScreenState();
}

class _SingleProductScreenState extends State<SingleProductScreen> {

  Future<ShopingModel>getShopingSinglePos()async
  {
  String url = 'https://fakestoreapi.com/products/1';
  //get api responce
  http.Response responce = await http.get(Uri.parse(url));
  if (responce.statusCode==200){
    var jsonShoping = jsonDecode(responce.body);
    // convert json to shoping model
    ShopingModel shopingModel = ShopingModel.fromJson(jsonShoping);

    await Future.delayed(const Duration(microseconds: 10));
    return shopingModel;

  }else{
    throw Exception('Somethng went Wrong');
  }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shoping products '),
        backgroundColor: Colors.deepPurple.shade600,
        foregroundColor: Colors.blueGrey.shade100,
      ),
      body: FutureBuilder<ShopingModel>(future:getShopingSinglePos(), builder: (context, snapshot){
        if (snapshot.hasData){
          ShopingModel shopingModel = snapshot.data!;
          return Card(
            child: Column(
              children: [
                Text(shopingModel.title!, style: const TextStyle(fontSize: 16),),
                const Divider(),
                Text(shopingModel.image!, style: const TextStyle(fontSize: 12),),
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
