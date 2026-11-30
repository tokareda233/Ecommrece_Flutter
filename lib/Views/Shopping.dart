import 'package:e_commerce_project/Components/CustomElevatedButton.dart';
import 'package:e_commerce_project/Providers/CartProvider.dart';
import 'package:e_commerce_project/Providers/ShoppingProvider.dart';
import 'package:e_commerce_project/Views/CartPage.dart';
import 'package:e_commerce_project/Views/Search.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Shopping extends StatelessWidget {
   Shopping({super.key});


  @override
  Widget build(BuildContext context) {
    Cartprovider cartObj=Provider.of<Cartprovider>(context,listen: true);
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
         IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Cartpage(),));
         }, icon: Icon(Icons.shopping_cart,color:Colors.white)),
        ],
        leading: IconButton(onPressed:(){
          Navigator.push(context, MaterialPageRoute(builder: (context) =>Search(),));
        } , icon: Icon(Icons.search,color:Colors.white)),
      ),
      body: Consumer<Shoppingprovider>(
        builder: (context, value, child) {
        if(value.shoppingmodel==null){
          value.getProductsProvider();
          return Center(child: CircularProgressIndicator(),);
        }else{
          
          return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2), 
          itemBuilder: (context, index) => Card(
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  CircleAvatar(child: Image.network(value.shoppingmodel!.data[index]["image"]),),
                  Text(value.shoppingmodel!.data[index]["name"],style: TextStyle(fontWeight: FontWeight.bold),),
                  Text(value.shoppingmodel!.data[index]["description"],maxLines: 2,),
                  Text(value.shoppingmodel!.data[index]["price"].toString(),style: TextStyle(color: Colors.green),),
                  SizedBox(height: 5,),
                  ElevatedButton(onPressed: ()async{
                  await cartObj.AddCartProvider(value.shoppingmodel!.data[index]["id"] , 1);
                   
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(cartObj.Addcartmodel!)));
                  }, child: Text("Add To Cart",style: TextStyle(color: const Color.fromARGB(255, 106, 27, 120)),))
              
                ],
              ),
            ),
          ),);
        }
      },),


    );
  }
}