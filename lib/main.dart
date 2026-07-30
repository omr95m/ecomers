import 'package:ecomers_/view/screens/edite_screen.dart';
import 'package:ecomers_/viewModel/provider/admin_provider.dart';
import 'package:ecomers_/viewModel/provider/model_hud.dart';
import 'package:ecomers_/view/screens/add_productScreem.dart';
import 'package:ecomers_/view/screens/admin_screen.dart';
import 'package:ecomers_/view/screens/home_page.dart';
import 'package:ecomers_/view/screens/log_inScreen.dart';
import 'package:ecomers_/view/screens/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final user=FirebaseAuth.instance.currentUser;
  String initRout=(user!=null)?AdminScreen.screenRout:LogInScreen.pageRoute;
  runApp(Ecomers(initRouteFunction: initRout,));
}

class Ecomers extends StatelessWidget {
  final String initRouteFunction;
  const Ecomers({super.key, required this.initRouteFunction});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ModalProgresHudProvider>(
          create: (context) => ModalProgresHudProvider(),
        ),

        ChangeNotifierProvider<AdminProvider>(
          create: (context) => AdminProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute:initRouteFunction,
        routes: {
          LogInScreen.pageRoute: (context) => LogInScreen(),
          SignupScreen.id: (context) => SignupScreen(),
          HomePage.screenRout: (context) {
            return HomePage();
          },
          AdminScreen.screenRout: (context) {
            return AdminScreen();
          },
          AddProductscreem.screenRout: (context) {
            return AddProductscreem();
          },
          EditeScreen.screenRout: (context) => EditeScreen(),
        },
      ),
    );
  }
}
