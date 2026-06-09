import 'dart:async';
import 'package:flutter/material.dart';
import 'package:new_mobile/splash_screen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return  HomeBackground(
      child:SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/images/Group 36.png', width: 24, height: 24,),
                  SizedBox(width: 8,),
                  RichText(
                      text:TextSpan(
                          text: 'Hello ',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                          children: [
                            TextSpan(
                                text: 'Victor',
                                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)
                            )
                          ]
                      ) ),

                  Spacer(),
                  Icon(Icons.notifications,color: Colors.white,),
                ],
              ),
            ),
            SizedBox(height:30 ,),
            Container(
              height: 159,
              width: 309,
              decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(image: AssetImage('assets/images/Layer 2.png'),alignment: AlignmentGeometry.bottomEnd,scale: 0.9)
              ),
              child: Column(
                children: [
                  Text('NGN Wallet ', style: TextStyle(color: Colors.white, fontSize: 12),),

                ],
              ),
            ),
            SizedBox(height: 20,),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    height: 109,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(image: AssetImage('assets/images/Layer 2.png'),alignment: AlignmentGeometry.bottomEnd )
                    ),
                    child: Column(
                      children: [
                        Text('NGN Wallet ', style: TextStyle(color: Colors.white, fontSize: 12),),

                      ],
                    ),
                  ),
                ),
              ],
            ),

          ],
        ),
      )
    );
  }
}


class HomeBackground extends StatelessWidget {
  HomeBackground({required this.child});
  Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            height:(237),
            decoration: BoxDecoration(
                color:Colors.pink,
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(32),
                    bottomLeft: Radius.circular(32)
                )
            ),
          ),
          child
        ],
      ),
    );
  }
}