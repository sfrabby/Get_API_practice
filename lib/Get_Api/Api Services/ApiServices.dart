import 'dart:convert';
import 'dart:developer';
import '../Model/Api model.dart';
import 'package:http/http.dart' as http;

class apiservices {

Future<List<GetProductModel>?> GetProduct() async{
  try{
    var URL = Uri.parse("https://fakestoreapi.com/products");
    var response = await http.get(URL);
    if(response.statusCode ==200){
      List<GetProductModel> getProductModel = List<GetProductModel>.from(jsonDecode(response.body).map((x)=>GetProductModel.fromJson(x) ));
      return getProductModel;

    }
    
    
  }
  catch(error){
    log(error.toString());
  }
  return null;
}



}