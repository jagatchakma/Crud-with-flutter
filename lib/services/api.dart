import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:md_tast_front/model/product_model.dart';

class Api {
  static const baseUrl = "http://192.168.0.108:5000";

  // post operration
  static addProduct(Map pData) async {
    try {
      final response =
          await http.post(Uri.parse("$baseUrl/products"), body: pData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = jsonDecode(response.body.toString());
        print(data);
      } else {
        print("Failed to add product: ${response.statusCode}");
      }
    } catch (e) {
      print(e.toString());
    }
  }

  // get operation
  static getProduct() async {
    List<Product> products = [];

    try {
      final response = await http.get(Uri.parse("$baseUrl/allproducts"));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        //
        data['products'].foreach((value) => {
              products.add(Product(
                name: value['name'],
                price: value['price'],
                address: value['address'],
              ))
            });
        return products;
        //
        // print(data);
        // return data;
      } else {
        print("Failed to load all products: ${response.statusCode}");
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
