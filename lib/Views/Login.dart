import 'package:e_commerce_project/Components/CustomElevatedButton.dart';
import 'package:e_commerce_project/Components/CustomTextFormField.dart';
import 'package:e_commerce_project/Providers/AuthProvider.dart';
import 'package:e_commerce_project/Providers/PasswordProvider.dart';
import 'package:e_commerce_project/Views/Shopping.dart';
import 'package:e_commerce_project/Views/SignUp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
   GlobalKey<FormState>formKey =GlobalKey<FormState>();
   TextEditingController EmailController=TextEditingController();
   TextEditingController PasswordController=TextEditingController();
   
  Login({super.key});
  @override
  Widget build(BuildContext context) {
    
    Authprovider providerobj =Provider.of<Authprovider>(context,listen: false);
     return Scaffold(
         body: Center(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Form(
              key:formKey ,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Center(
                 child: SizedBox(
                 height: 200, 
                 width: 160,  
                 child: Image.network(
                "https://cdni.iconscout.com/illustration/premium/thumb/sign-up-page-illustration-svg-download-png-1598253.png",
                 fit: BoxFit.cover, 
                 ),
               ),
               ),
                  Text("Welcome back",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                  Text("Enter your credentials to login"),
                  SizedBox(height: 30,),
                 
                  CustomTextField(obsecure: false,preIcon: Icons.email, labell: "Email",TextController: EmailController,
                   validate:(EmailController){
                    if(EmailController==null){
                      return "value can not be null";
                    }
                    if(EmailController.isEmpty){
                      return "value can not be empty";
                    }
                    if(EmailController.contains("@")==false){
                      return "Invalid email format";
                    }
                    return null;
                  },
                  ),
                  SizedBox(height: 10,),
                  Consumer<Passwordprovider>(
                    builder: (context, value, child) => 
                     CustomTextField(preIcon: Icons.lock, labell: "Password",
                    sufIcon: value.ishidden? Icons.visibility_off:Icons.visibility,
                    onPressedsuffix: value.toggle,
                    obsecure: value.ishidden?true:false,
                    TextController: PasswordController,
                     validate:(PasswordController){
                      if(PasswordController==null){
                        return "value can not be null";
                      }
                      if(PasswordController.isEmpty){
                        return "value can not be empty";
                      }
                      if(PasswordController.length<6){
                        return "Enter more than 6 characters";
                      }
                      return null;
                    },
                    ),
                  ),
                
                  SizedBox(height:30,),
                  Customelevatedbutton(onPressed: ()async{
                    if(formKey.currentState!.validate()){
                        await providerobj.LoginRequestProvider(EmailController.text, PasswordController.text);
                       if(providerobj.loginmodel!.status==true){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => Shopping(),));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(providerobj.loginmodel!.message)));
                       }else{
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(providerobj.loginmodel!.message)));
                       }
                     
                
                     
                    }
                  },text: "Login",),
                  SizedBox(height:40,),
                  Divider(endIndent:20 , indent: 20,),
                  SizedBox(height:30,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Do not have an account? "),
                      SizedBox(width: 3,),
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp(),));
                      }, child: Text("Sign Up",style: TextStyle(color: Color(0xff123B63),fontWeight: FontWeight.bold,fontSize: 17),))
                    ],
                  )
                ],
              ),
            ),
          ),
         ),
       
    );
  }
}