import 'package:exa_app/2_lesson/services/api_service/api_service.dart';
import 'package:flutter/cupertino.dart';

class ProductsViewModel extends ChangeNotifier{

  List products = [];
  bool isloding = false;


  void getAllProducts() async {
    changeLoading();
    products = await ApiService().getAllProducts();
    changeLoading();
  }

  void changeLoading(){
    isloding = !isloding;
    notifyListeners();

  }

}