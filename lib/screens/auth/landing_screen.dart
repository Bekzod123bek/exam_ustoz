import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:exam/colors/app_colors.dart';

import '../../gen/assets.gen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 70,
        
              child: Image.asset(
                Assets.images.food.path,
                width: double.infinity,
                height: double.infinity,
        
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 30,
        
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Text(
                      'Use your uber account to get started',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
        
                    SizedBox(height: 20),
        
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, '/signup');
                      },
                      child: Container(
                        padding: EdgeInsets.only(left: 24,bottom: 11,top: 11,right: 24),
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
        
                          color: Color(0xffF5F5F5),
                          border: Border.all(color: Color(0xffE6E6E6), width: 1)
        
                        ),
                        child: Row(
        
                          children: [
                            Image.asset(
                              Assets.images.flag.path,
                              height: 30,
                              width: 45,
        
                              fit: BoxFit.cover,
                            ),
                            SizedBox(width: 10),
        
                            Text(
                              '+44',
                              style: TextStyle(
                                fontSize:16 ,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black,
                              ),
                            ),
                            SizedBox(width: 10),
        
        
                            SvgPicture.asset(
                              Assets.icons.down,
                              height: 20,
                              width: 20,
        
                              fit: BoxFit.cover,
                            ),
        
        
        
        
                            SizedBox(width: 40),
        
        
        
                            Text(
                              '232 188 7651',
                              style: TextStyle(
                                fontSize:16 ,
                                fontWeight: FontWeight.w500,
                                color: AppColors.grey,
                              ),
                            ),
        
        
                          ],
                        ),
                      ),
                    )
        
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
