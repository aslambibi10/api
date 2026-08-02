import 'package:app_a/model/shopingmodel.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class Product extends StatelessWidget {
  final ShopingModel product;
  const Product({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Center(child: Hero(
                tag: product.title!,
                //yahan pr b cachednetworkimage use karengy
                child: CachedNetworkImage(imageUrl: product.image!, height: 200,width: 200, fit: BoxFit.fill,))),
            Text(product.title!,),
            const Divider(),
            Text(product.description!,),
            const Divider(),
            Text('Price \$${product.price}'),
            const Divider(),
            Text(product.category!,),
            const Divider(),
            Text(  '${product.rating}',),
          ],
        ),
      ),
    );
  }
}
