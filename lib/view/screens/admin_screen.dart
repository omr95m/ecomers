import 'package:ecomers_/consts.dart';
import 'package:ecomers_/view/screens/add_productScreem.dart';
import 'package:ecomers_/view/screens/edite_screen.dart';
import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  static String screenRout = 'adminScreen';
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            customButton('Add Product', () {
              Navigator.pushNamed(context, AddProductscreem.screenRout);
            }),
            customButton('Edite Product', () {  Navigator.pushNamed(context, EditeScreen.screenRout);}),
            customButton('View Orders', () {}),
          ],
        ),
      ),
    );
  }

  Widget customButton(String text, Function()? fun) => Padding(
    padding: const EdgeInsets.only(bottom: 20.0),
    child: MaterialButton(
      onPressed: fun,
      color: const Color.fromARGB(255, 216, 212, 212),
      child: Text(text, style: TextStyle(fontSize: 17)),
    ),
  );
}
