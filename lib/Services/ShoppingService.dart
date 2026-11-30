import 'package:dio/dio.dart';
import 'package:e_commerce_project/Models/ShoppingModel.dart';

class Shoppingservice {

static Dio dio=Dio();
static Future<Shoppingmodel> getProductsService()async{
  try{
    Response response =await dio.get("https://e-shoppingapi.runasp.net/api/products");
    return Shoppingmodel.fromJson(response.data);
  }catch(e){
    throw Exception(e);
  }
}

}