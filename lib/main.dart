import 'package:ecomers_/screens/log_inScreen.dart';
import 'package:ecomers_/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async{
 
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
  runApp(Ecomers());
}

class Ecomers extends StatelessWidget {
  const Ecomers({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: LogInScreen.pageRoute,
      routes: {LogInScreen.pageRoute: (context) => LogInScreen(),
      SigninScreen.id:(context) => SigninScreen(),
      },
    );
  }
}
