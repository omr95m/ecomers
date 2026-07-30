import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomers_/consts.dart';
import 'package:ecomers_/model/product_model/product.dart';

class FireStorClass {
  final FirebaseFirestore _fireStor = FirebaseFirestore.instance;

  Future<void> addProduct(ProductModel product) async {
    await _fireStor.collection(productColection).add({
      productName: product.name,
      productPrice: product.price,
      productDescreption: product.descreption,
      productCategory: product.category,
      productLocation: product.location,
    });
  }

  Stream<QuerySnapshot> loadProduct()  { 
    return _fireStor.collection(productColection).snapshots();
    
  }
}
