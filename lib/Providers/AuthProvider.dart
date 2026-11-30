import 'package:e_commerce_project/Models/AuthModel.dart';
import 'package:e_commerce_project/Services/AuthService.dart';
import 'package:flutter/foundation.dart';


class Authprovider extends ChangeNotifier {

AuthModel? signupmodel;

signUpRequestprovider(String Name,String Email,String Password,String Phone)async{

signupmodel=await AuthService.signUpRequestServic(Name, Email, Password, Phone);
}


AuthModel? loginmodel;

LoginRequestProvider(String Email,String Password)async{
  
 loginmodel= await AuthService.LoginRequestServic(Email, Password);
 notifyListeners();
}

}