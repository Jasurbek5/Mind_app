import 'package:exa_app/2_lesson/data/models/product_model.dart';
import 'package:flutter/cupertino.dart';

import '../services/api_service/api_service.dart';

class ProductViewModel extends ChangeNotifier{

  ProductModel? products;
  bool isloding = false;


  void getSingleProduct() async {
    changeLoading();
    products = await ApiService().getAllProducts();
    changeLoading();
  }

  void changeLoading(){
    isloding = !isloding;
    notifyListeners();
  }
}