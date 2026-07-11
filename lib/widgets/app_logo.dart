
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    required this.screenHeight,
  });

  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: SizedBox(
        height: screenHeight * .2,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image(image: AssetImage('images/icons/icons8-buy-100.png')),
            Positioned(
              bottom: 0,
              child: Text(
                'Buy it',
                style: TextStyle(fontFamily: 'pacifico', fontSize: 33),
              ),
            ),
          ],
        ),
      ),
    );
  }
}