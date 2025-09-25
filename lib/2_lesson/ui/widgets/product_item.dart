import 'package:exa_app/2_lesson/data/models/product_model.dart';
import 'package:flutter/material.dart';

import '../description/description_page.dart';

class ProductItem extends StatelessWidget {
  ProductModel product;
  ProductItem({required this.product,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => DescriptionPage()));
      },

      child: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.blue)
        ),
        child: ListTile(
          title: Text(product.title),
          subtitle: Image.network(product.image, height: 100,),
        ),
      ),
    );
  }
}
