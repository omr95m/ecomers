import 'package:ecomers_/consts.dart';
import 'package:ecomers_/services/service.dart';
import 'package:ecomers_/widgets/app_logo.dart';
import 'package:ecomers_/widgets/text_filed.dart';
import 'package:flutter/material.dart';

class SigninScreen extends StatelessWidget {
  static String id = 'screenRout';
  SigninScreen({super.key});
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  String email = '', password = '';
  Auth auth=Auth();

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: mainColor,
      body: Form(
        key: _globalKey,
        child: ListView(
          children: [
            AppLogo(screenHeight: screenHeight),

            SizedBox(height: screenHeight * .1),
            CostomTexrFiled(
              onChanged: (val) {},
              icon: Icons.person,
              title: 'Enter your name',
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'please Enter your name';
                }
                return null;
              },
            ),
            SizedBox(height: screenHeight * .02),
            CostomTexrFiled(
              onChanged: (val) {
                email = val;
              },
              icon: Icons.email,
              title: 'Enter your email',
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'please Enter your email';
                }
                return null;
              },
            ),
            SizedBox(height: screenHeight * .02),
            CostomTexrFiled(
              onChanged: (val) {
                password = val;
              },
              icon: Icons.key,
              title: 'Enter your Password',
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'please Enter your password';
                }
                return null;
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 49.0,
                vertical: 30,
              ),

              child: MaterialButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                color: Colors.black,
                onPressed: () {
                  if (_globalKey.currentState!.validate()) {
                    _globalKey.currentState!.save();
                    auth.siginUp(email, password);
                  
                  }
                },
                child: Text('Signin', style: TextStyle(color: Colors.white)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('you have an acount?'),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, SigninScreen.id);
                  },
                  child: Text(
                    'click here',
                    style: TextStyle(color: Colors.blue, fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
