import 'package:exa_app/2_lesson/ui/widgets/product_item.dart';
import 'package:exa_app/2_lesson/view_model/products_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    var myProvider = context.read<ProductsViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Product Page')),
      body: Consumer<ProductsViewModel>(
        builder: (context, value, child) {
          if (myProvider.isloding) {
            return const Center(child: CircularProgressIndicator());
          }
          if (myProvider.products.isNotEmpty) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: myProvider.products.length,
              itemBuilder:
                  (context, index) => ProductItem(product: myProvider.products[index]),
            );
          }

          else {
            return Center(child: const Text("Ma'lumot topilmadi😔", style: TextStyle(fontSize: 20),));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ProductsViewModel>().getAllProducts();
        }, child: const Icon(Icons.refresh),
      ),
    );
  }
}
