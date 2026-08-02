import 'dart:convert';

import 'package:app_a/model/shopingmodel.dart';
import 'package:app_a/screens/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart'as http;

//hero widget chiz ko animate type banata ha --> jaise pic uth kr dosry page pr gayi


class ListProductScreen extends StatefulWidget {
  const ListProductScreen({super.key});

  @override
  State<ListProductScreen> createState() => _ListProductScreenState();
}

class _ListProductScreenState extends State<ListProductScreen> {


  //function

  Future<List<ShopingModel>>getShopinglist()async{

    String url ='https://fakestoreapi.com/products';
    http.Response response = await http.get(Uri.parse(url));

    if(response.statusCode==200){
      List<ShopingModel> shoping = [];
      var jsonresponce = jsonDecode(response.body);
      for(var dabaaa in jsonresponce){
        ShopingModel shopingModel = ShopingModel.fromJson(dabaaa);
        shoping.add(shopingModel);
      }
      await Future.delayed(const Duration(seconds: 3));
      return shoping;

    }else{
      throw Exception('somthing went wrong');

    }
  }
  //end

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shoping products List'),
        backgroundColor: Colors.blueGrey.shade900,
        foregroundColor: Colors.blueGrey.shade100,
      ),
      body: FutureBuilder<List<ShopingModel>>(
          
          future:getShopinglist(),
          builder: (context, snapshot){

        if (snapshot.hasData){
          List<ShopingModel> shopingModel = snapshot.data!;

          return ListView.builder(
            itemCount: shopingModel.length,
            itemBuilder: (context, index){
              ShopingModel product = shopingModel[index];
              return GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context){
                    return Product(product: product);
                  }));
                },
                child: Card(
                  color: Colors.blueGrey.shade300,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 10,
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Hero(
                                
                                tag: product.title!,
                                // xhild ta yahan py image.network ka
                                child: CachedNetworkImage(imageUrl: product.image!,width: 50,height: 50,fit: BoxFit.fill,

                                ),

                            ),

                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,// yh text ko align karny k liye
                            children: [
                              Text(product.title!, maxLines: 2, overflow: TextOverflow.ellipsis,),
                              Text('Price \$${product.price}')
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },

          );
        }else if(snapshot.hasError){
          return Center(child: Text('${snapshot.error}'));// best line use for ur understanding only app mn na disply karana
        }else{
          return const Center(child: SpinKitCircle(color: Colors.blueGrey,));
        }
      }),
    );
  }
}


