import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practise/Widgets/shimmer_effect.dart';
import 'package:provider_practise/providers/getproducts.dart';
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      context.read<ProductProvider>().getdata();
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider=context.watch<ProductProvider>();
    return Scaffold(
      body: Center(
        child: provider.isLoading?ShimmerEffect()

            :ListView.builder(
          itemCount: provider.products.length,
          itemBuilder: (context,index){
            final products=provider.products[index];
            return  ListTile(
              leading: Image.network(products.thumbnail, width: 50),
              title: Text(products.title),
              subtitle: Text(products.category),
              trailing: Text("₹${products.price}",style: TextStyle(color: Colors.green),),
            );
          },
        ),
      ),
    );
  }
}
