import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_commerce_project/Providers/ShoppingProvider.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
   
    if (Provider.of<Shoppingprovider>(context, listen: false).allProducts.isEmpty) {
      Provider.of<Shoppingprovider>(context, listen: false).getProductsProvider();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) {
                Provider.of<Shoppingprovider>(context, listen: false)
                    .searchProducts(value);
              },
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search, color: Colors.teal),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          
         
          Expanded(
            child: Consumer<Shoppingprovider>(
              builder: (context, provider, child) {
                if (provider.allProducts.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.teal),
                  );
                }

                if (provider.filteredProducts.isEmpty) {
                  return const Center(child: Text("No Matching data"));
                }

                return ListView.builder(
                  itemCount: provider.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final item = provider.filteredProducts[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text(item["name"]??" " ),
                        subtitle: Text("\$${item["price"] ??0}"),
                        leading:Image.network(item["image"]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}