import 'package:ecomers_/consts.dart';
import 'package:ecomers_/viewModel/provider/admin_provider.dart';
import 'package:ecomers_/viewModel/provider/model_hud.dart';
import 'package:ecomers_/view/screens/admin_screen.dart';
import 'package:ecomers_/view/screens/home_page.dart';
import 'package:ecomers_/view/screens/signup_screen.dart';
import 'package:ecomers_/viewModel/services/service.dart';
import 'package:ecomers_/view/widgets/app_logo.dart';
import 'package:ecomers_/view/widgets/text_filed.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LogInScreen extends StatelessWidget {
  static String pageRoute = 'loginScreen';
  LogInScreen({super.key});
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  String email = '', password = '';
  Auth auth = Auth();
  final adminPassowrd = '12341234';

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
                  _validate(context);
                },
                child: Text('Signin', style: TextStyle(color: Colors.white)),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('dont have an acount?'),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, SignupScreen.id);
                  },
                  child: Text(
                    'click here',
                    style: TextStyle(color: Colors.blue, fontSize: 16),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Provider.of<AdminProvider>(
                          context,
                          listen: false,
                        ).isAdminOrUser(true);
                      },
                      child: Text(
                        'log in as a user', //user
                        style: TextStyle(
                          color: Provider.of<AdminProvider>(context).isAdmin
                              ? Colors.white
                              : mainColor,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Provider.of<AdminProvider>(
                          context,
                          listen: false,
                        ).isAdminOrUser(false);
                      },
                      child: Text(
                        'log in as admin', //admin
                        style: TextStyle(
                          color: Provider.of<AdminProvider>(context).isAdmin
                              ? mainColor
                              : Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text('.      admin@gmail.com')
          ],
        ),
      ),
    );
  }

  void _validate(BuildContext context) async {
    final modelHude = Provider.of<ModalProgresHudProvider>(
      context,
      listen: false,
    );
    modelHude.changeProgresValue(true);
    if (_globalKey.currentState!.validate()) {
      _globalKey.currentState!.save();
      if (Provider.of<AdminProvider>(context, listen: false).isAdmin) {
        if (password == adminPassowrd) {
          try {
            await auth.login(email, password);
            Navigator.pushNamed(context, AdminScreen.screenRout);
          } catch (e) {
            modelHude.changeProgresValue(false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(e.toString())));
          }
        } else {
          modelHude.changeProgresValue(false);

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('some thing went wrong')));
        }
      } else {
        try {
          await auth.login(email, password);
          Navigator.pushNamed(context, HomePage.screenRout);
        } catch (e) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        }
      }
    }
    modelHude.changeProgresValue(false);
  }
}
