import 'package:dio/dio.dart';
import 'package:e_commerce_project/Models/AuthModel.dart';
import 'package:shared_preferences/shared_preferences.dart';


class  AuthService{

static  Dio dio =Dio(); 
static Future<AuthModel> signUpRequestServic(String Name,String Email,String Password,String Phone)async{

  try{

    Response response =await dio.post("https://e-shoppingapi.runasp.net/api/auth/register",
  data: {
    "UserName":Name,
    "email":Email,
    "phone":Phone,
    "password":Password
  });
  return AuthModel.fromJson(response.data);
  }on DioException catch(dioErorrMessage){
    throw Exception(dioErorrMessage);

  }catch(ErorrMesage){
    throw Exception(ErorrMesage);
  }
}

static Future<AuthModel> LoginRequestServic(String Email,String Password)async{

  try{

    Response response =await dio.post("https://e-shoppingapi.runasp.net/api/auth/login",
  data: {
    
    "Email":Email,
   
    "Password":Password
  });
print(response.data["data"]["token"]);

SharedPreferences prefs=await SharedPreferences.getInstance();
 await prefs.setString("token",response.data["data"]["token"]);

  return  AuthModel.fromJson(response.data);
  }on DioException catch(dioErorrMessage){
    throw Exception(dioErorrMessage);

  }catch(ErorrMesage){
    throw Exception(ErorrMesage);
  }
}

}