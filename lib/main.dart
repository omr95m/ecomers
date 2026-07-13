import 'package:ecomers_/provider/admin_provider.dart';
import 'package:ecomers_/provider/model_hud.dart';
import 'package:ecomers_/screens/home_page.dart';
import 'package:ecomers_/screens/log_inScreen.dart';
import 'package:ecomers_/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(Ecomers());
}

class Ecomers extends StatelessWidget {
  const Ecomers({super.key});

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
        initialRoute: LogInScreen.pageRoute,
        routes: {
          LogInScreen.pageRoute: (context) => LogInScreen(),
          SignupScreen.id: (context) => SignupScreen(),
          HomePage.screenRout: (context) {
            return HomePage();
          },
        },
      ),
    );
  }
}
