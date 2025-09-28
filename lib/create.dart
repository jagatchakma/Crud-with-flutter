import 'package:flutter/material.dart';
import 'package:md_tast_front/services/api.dart';

class Create extends StatefulWidget {
  const Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  var nameController = TextEditingController();
  var priceController = TextEditingController();
  var addressController = TextEditingController();

  // var onSubmit = () {
  //   var name = nameController.text.toString();
  //   var price = priceController.text.toString();
  //   var address = addressController.text.toString();
  //   //
  //   // print("Name: $name, Price: $price, Address: $address");
  // };
  ///////////////////////////
  void onSubmit() {
    var name = nameController.text.toString();
    var price = priceController.text.toString();
    var address = addressController.text.toString();

    var data = {
      "name": nameController.text.toString(),
      "price": priceController.text.toString(),
      "address": addressController.text.toString(),
    };

    Api.addProduct(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Data"),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0, vertical: 10),
                child: TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Name',
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0, vertical: 10),
                child: TextField(
                  controller: priceController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Price',
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0, vertical: 10),
                child: TextField(
                  controller: addressController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Address',
                  ),
                ),
              ),
              // ElevatedButton(onPressed: onSubmit, child: Text("Submit"))
              ElevatedButton(onPressed: (){
                onSubmit();
                }, child: Text("Submit"))
            ],
          ),
        ),
      )
    );
  }
}
