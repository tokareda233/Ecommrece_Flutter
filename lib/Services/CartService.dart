import 'package:dio/dio.dart';
import 'package:e_commerce_project/Models/CartModel.dart';
import 'package:e_commerce_project/Models/ShoppingModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cartservice {

static Dio dio=Dio();
static Future<Cartmodel> getCartService()async{
  try{
    SharedPreferences prefs=await SharedPreferences.getInstance();
    String? token=prefs.getString("token");
    Response response =await dio.get("https://e-shoppingapi.runasp.net/api/Cart",
    options: Options(
       headers: {
          "Authorization": "Bearer $token",
        },
    ));
    return Cartmodel.fromJson(response.data);
  }catch(e){
    throw Exception(e);
  }
}

static Future<String> AddToCartService(int ProductId,int Quantity)async{
try{
    SharedPreferences prefs=await SharedPreferences.getInstance();
    String? token=prefs.getString("token");
   Response response =await dio.post("https://e-shoppingapi.runasp.net/api/Cart",
   data: {
    "ProductId":ProductId,
    "Quantity":Quantity
   },
    options: Options(
       headers: {
          "Authorization": "Bearer $token",
        },
    ));
    print(response.data["message"]);
      return response.data["message"];

  }catch(e){
    throw Exception(e);
  }
}

static Future<void> PutQuantitiyService(int id,int Quantity)async{
try{
    SharedPreferences prefs=await SharedPreferences.getInstance();
    String? token=prefs.getString("token");
   Response response =await dio.put("https://e-shoppingapi.runasp.net/api/Cart/${id}",
   data: {
    
    "Quantity":Quantity
   },
    options: Options(
       headers: {
          "Authorization": "Bearer $token",
        },
    ));
    
  }catch(e){
    throw Exception(e);
  }
}


static Future<void> DeleteCartService(int id)async{
try{
    SharedPreferences prefs=await SharedPreferences.getInstance();
    String? token=prefs.getString("token");
   Response response =await dio.delete("https://e-shoppingapi.runasp.net/api/Cart/${id}",
    options: Options(
       headers: {
          "Authorization": "Bearer $token",
        },
    ));
    
  }catch(e){
    throw Exception(e);
  }
}
}