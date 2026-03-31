import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:provider_practise/models/produtcs.dart';

class ApiServices {

  final url="https://dummyjson.com/products";

  Future<List<ProductModel>> fetchproducts()async{
    try{
      http.Response response=await http.get(Uri.parse(url));
      if(response.statusCode==200){
        final decode=jsonDecode(response.body);
        final List productlist=decode['products'];

        return productlist.map((e)=>ProductModel.fromJson(e)).toList();
      }
      else{
        throw Exception("Failed to load products");
      }
    }
    catch(e){
      throw Exception("error ${e.toString()}");
    }
  }
}