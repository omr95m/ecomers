import 'package:ecomers_/consts.dart';
import 'package:ecomers_/screens/signup_screen.dart';
import 'package:ecomers_/widgets/app_logo.dart';
import 'package:ecomers_/widgets/text_filed.dart';
import 'package:flutter/material.dart';

class LogInScreen extends StatelessWidget {
  static String pageRoute = 'loginScreen';
  LogInScreen({super.key});
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  String email = '', password = '';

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
              icon: Icons.email,
              title: 'Enter your email',
              onChanged: (val) {
                email = val;
              },
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'please Enter your email';
                }
                return null;
              },
            ),
            SizedBox(height: screenHeight * .02),
            CostomTexrFiled(
              icon: Icons.key,
              title: 'Enter your Password',
              onChanged: (val) {
                password = val;
              },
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
                    Navigator.pushNamed(context, SigninScreen.id);
                    print('xxxxx');
                  }
                },
                child: Text('login', style: TextStyle(color: Colors.white)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('dont have an acount?'),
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
