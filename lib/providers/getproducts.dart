import 'package:flutter/cupertino.dart';
import 'package:provider_practise/models/produtcs.dart';
import 'package:provider_practise/services/getproducts.dart';

class ProductProvider extends ChangeNotifier {
  final ApiServices _apiServices = ApiServices();

  List<ProductModel> _products = [];
  bool _isLoading = false;
  String _error = "";

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> getdata()async{
    _isLoading=true;
    notifyListeners();
    try{
      _products=await _apiServices.fetchproducts();
    }
    catch(e){
      _error=e.toString();
    }
    finally{
      _isLoading=false;
      notifyListeners();
    }

  }
}
