import 'package:e_commerce_project/Components/CustomElevatedButton.dart';
import 'package:e_commerce_project/Components/CustomTextFormField.dart';
import 'package:e_commerce_project/Providers/AuthProvider.dart';
import 'package:e_commerce_project/Providers/PasswordProvider.dart';
import 'package:e_commerce_project/Views/Login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class SignUp extends StatelessWidget {
  GlobalKey<FormState>formKey =GlobalKey<FormState>();
   TextEditingController UserNameController=TextEditingController();
   TextEditingController EmailController=TextEditingController();
   TextEditingController PasswordController=TextEditingController();
   TextEditingController PhoneController=TextEditingController();
   SignUp({super.key});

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
                  
                  Text("Register",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                  Text("Please register to login"),
                  SizedBox(height: 30,),
                  CustomTextField(obsecure: false,preIcon: Icons.person, labell: "UserName",TextController: UserNameController,
                  validate:(UserNameController){
                    if(UserNameController==null){
                      return "value can not be null";
                    }
                    if(UserNameController.isEmpty){
                      return "value can not be empty";
                    }
                    return null;
                  },
                  ),
                  SizedBox(height: 10,),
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
                     CustomTextField(preIcon: Icons.lock, labell: "Password",TextController: PasswordController,
                    sufIcon: value.ishidden? Icons.visibility_off:Icons.visibility,
                    onPressedsuffix: value.toggle,
                    obsecure: value.ishidden?true:false,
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
                  SizedBox(height: 10,),
                  CustomTextField(obsecure: false,preIcon: Icons.lock, labell: "Phone",TextController: PhoneController,
                   validate:(PhoneController){
                    if(PhoneController==null){
                      return "value can not be null";
                    }
                    if(PhoneController.isEmpty){
                      return "value can not be empty";
                    }
                    if(PhoneController.length<11){
                      return "phone must be 11 characters";
                    }
                    return null;
                  },
                  ),
                  SizedBox(height:30,),
                  Customelevatedbutton(onPressed: ()async{
                    if(formKey.currentState!.validate()){
                   await providerobj.signUpRequestprovider(UserNameController.text, EmailController.text, PasswordController.text, PhoneController.text);
                    
                    if(providerobj.signupmodel!.status==true){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("${providerobj.signupmodel!.message}")));
                    }else{
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("${providerobj.signupmodel!.message}")));
                    }
                   
                    }
                   
                    
                  },text: "Sign Up",),
                
                 
                  SizedBox(height:20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Already have an account? "),
                    
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                      }, child: Text("Sign In",style: TextStyle(color: Color(0xff123B63),fontWeight: FontWeight.bold,fontSize: 17),))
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