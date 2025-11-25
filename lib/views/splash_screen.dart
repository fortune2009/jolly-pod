import 'package:flutter/material.dart';
import '../constants/app_images.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.splashBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 80,
              right: 80,
              top: MediaQuery.of(context).size.height / 5,
              child: Center(
                child: Image.asset(AppImages.splashLogo),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
