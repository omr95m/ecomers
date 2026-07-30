import 'package:ecomers_/consts.dart';
import 'package:ecomers_/model/product_model/product.dart';
import 'package:ecomers_/view/widgets/text_filed.dart';
import 'package:flutter/material.dart';
import 'package:ecomers_/viewModel/services/fire_stor.dart';

class AddProductscreem extends StatefulWidget {
  static String screenRout = 'add product';
  const AddProductscreem({super.key});

  @override
  State<AddProductscreem> createState() => _AddProductscreemState();
}

class _AddProductscreemState extends State<AddProductscreem> {
  String name = '', price = '', descreption = '', category = '', location = '';
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  FireStorClass fireStore = FireStorClass();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _globalKey,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CostomTexrFiled(
                onChanged: (val) {
                  name = val;
                },
                title: 'Product Name',
                validator: (val) {
                 if (val==null||val.isEmpty) {
                    return 'please fill the form';
                 }
               
                },
              ),
              CostomTexrFiled(
                onChanged: (val) {
                  price = val;
                },
                title: 'Product price',
                 validator: (val) {
                 if (val==null||val.isEmpty) {
                    return 'please fill the form';
                 }
               
                },
              ),
              CostomTexrFiled(
                onChanged: (val) {
                  descreption = val;
                },
                title: 'Product descreption',
                validator: (val) {
                 if (val==null||val.isEmpty) {
                    return 'please fill the form';
                 }
               
                },
              ),
              CostomTexrFiled(
                onChanged: (val) {
                  category = val;
                },
                title: 'Product category',
                 validator: (val) {
                 if (val==null||val.isEmpty) {
                    return 'please fill the form';
                 }
               
                },
              ),
              CostomTexrFiled(
                onChanged: (val) {
                  location = val;
                },
                title: 'Product location',
                validator: (val) {
                 if (val==null||val.isEmpty) {
                    return 'please fill the form';
                 }
               
                },
              ),
              MaterialButton(
                color: mainColor,
                onPressed: () async{
                  if (_globalKey.currentState!.validate()) {
                    _globalKey.currentState!.save();
                 await   fireStore.addProduct(
                      ProductModel(
                        name: name,
                        price: price,
                        descreption: descreption,
                        category: category,
                        location: location,
                      ),
                    );
                 Navigator.pop(context);
                  }
                },
                child: Text('Add product'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
