import 'package:animate_do/animate_do.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:exam/colors/app_colors.dart';

import '../../gen/assets.gen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});


  @override
  State<Splash> createState() => _SplashState();


}




class _SplashState extends State<Splash> {
  
  Future<void> checkuser() async {
    await Future.delayed(Duration(seconds: 3));
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        Navigator.pushReplacementNamed(context, '/home');
        
      }
      else{
        Navigator.pushReplacementNamed(context, '/signup');

      }
    } catch (e) {
      Navigator.pushReplacementNamed(context, '/signup');

    }
    
  }
  @override
  void initState() {
    super.initState();
    checkuser();
  
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightblack,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInDown(
              child: Image.asset(
                Assets.images.logo2.path,
                width: 217,
                height: 41,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 10),
            FadeInRight(
              child: Image.asset(
                Assets.images.logo.path,
                width: 217,
                height: 41,
                fit: BoxFit.contain,
              ),
            ),

          ],
        ),
      ),


    );
  }
}
