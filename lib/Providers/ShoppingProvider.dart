import 'package:e_commerce_project/Models/ShoppingModel.dart';
import 'package:e_commerce_project/Services/ShoppingService.dart';
import 'package:flutter/material.dart';

class Shoppingprovider extends ChangeNotifier {
  List allProducts = [];
  List filteredProducts = [];
  Shoppingmodel? shoppingmodel;

  Future<void> getProductsProvider() async {
    try {
      shoppingmodel = await Shoppingservice.getProductsService();
      allProducts = shoppingmodel!.data;
      filteredProducts = allProducts;
      notifyListeners();
    } catch (e) {
      throw Exception(e);
    }
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredProducts = allProducts;
    } else {
      filteredProducts = allProducts
          .where((item) =>item["name"].toString().toLowerCase().contains(query.toLowerCase())).toList();
    }
    notifyListeners();
  }
}