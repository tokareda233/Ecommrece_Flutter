import 'package:e_commerce_project/Providers/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        title: Text("Cart",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.teal,
       
      ),
      body: Consumer<Cartprovider>(builder: (context, value, child) {
        if(value.Getcartmodel==null){
          value.getCartProvider();
          return Center(child: CircularProgressIndicator(),);
        }else{
          return ListView.builder(
            itemCount: value.Getcartmodel!.data.length,
            itemBuilder: (context, index) => Card(
               elevation: 3,
               child: ListTile(
                title: Text(value.Getcartmodel!.data[index]["productName"],style: TextStyle(fontWeight: FontWeight.bold),),
                 leading: Image.network(value.Getcartmodel!.data[index]["image"]),
                 trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: (){
                     int currentQty = value.Getcartmodel!.data[index]["quantity"];
                     int id = value.Getcartmodel!.data[index]["id"];
                     if (currentQty > 1) {
                      value.PutCartProvider(id, currentQty - 1);
                      }
                    }, icon: Icon(Icons.minimize_outlined)),
                    Text("${value.Getcartmodel!.data[index]["quantity"]}",style: TextStyle(fontWeight: FontWeight.bold),),
                    IconButton(onPressed: (){
                      int currentQty = value.Getcartmodel!.data[index]["quantity"];
                      int id = value.Getcartmodel!.data[index]["id"];
                     value.PutCartProvider(id, currentQty + 1);
                    }, icon: Icon(Icons.add)),
                    IconButton(onPressed: (){
                      value.DeleteCartProvider(value.Getcartmodel!.data[index]["id"]);
                    }, icon: Icon(Icons.delete,color: Colors.red,))
                  ],
                 ),
               ),
            ),);
        }
        
      },),
    );
  }
}