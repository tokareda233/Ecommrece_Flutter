import 'package:e_commerce_project/Models/CartModel.dart';
import 'package:e_commerce_project/Services/CartService.dart';
import 'package:flutter/material.dart';

class Cartprovider extends ChangeNotifier {

Cartmodel?Getcartmodel;
String?Addcartmodel;

getCartProvider()async{
  Getcartmodel=await Cartservice.getCartService();
  notifyListeners();
}
AddCartProvider(int ProductId,int Quantity)async{
Addcartmodel=await Cartservice.AddToCartService( ProductId, Quantity);
  await getCartProvider();
  
}

PutCartProvider(int id,int Quantity)async{
  await Cartservice.PutQuantitiyService(id, Quantity);
  await getCartProvider();
}

DeleteCartProvider(int id)async{
  await Cartservice.DeleteCartService(id);
  await getCartProvider();
}

}