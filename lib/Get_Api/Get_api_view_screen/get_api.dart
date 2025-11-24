

import 'package:flutter/material.dart';

import '../Api Services/ApiServices.dart';
import '../Model/Api model.dart';

class getApi extends StatefulWidget {
  const getApi({super.key});

  @override
  State<getApi> createState() => _getApiState();
}

class _getApiState extends State<getApi> {
  bool isLoading = false;
  List<GetProductModel> getProductModel = [];

  void GetProduct() async {
    setState(() {
      isLoading = true;
    });
    try {
      getProductModel = (await apiservices().GetProduct())!;
      setState(() {
        isLoading = false;
      });
    } catch (error) {
      print(Icons.error.toString());
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    GetProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.teal,
      title: Text("Get Api"),
      ),
      body: ListView.builder(
        itemCount: getProductModel.length,
        itemBuilder: (context, index) {
          final data = getProductModel[index];
          return ListTile(
            title: Text(data.title.toString(), style: TextStyle(color: Colors.red),),
            leading: Image.network(data.image.toString()),
            subtitle: Text(data.price.toString()),
          );
        },
      ),
    );
  }
}
