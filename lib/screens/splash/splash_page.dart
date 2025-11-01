import 'package:fairtech/core/constants/color/color_const.dart';
import 'package:fairtech/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2)).then((value) => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> HomePage()), (route) => false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorsConst.l246256,
      body: Column(children: [
        Expanded(
          flex: 20,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Image.asset(
                
                        'assets/images/logo.png',
                        color: Colors.white,
                      ),
            )),
        Expanded(
          flex: 3,
          child: Lottie.asset("assets/lottie/dots.json"))
      ]),
    );
  }
}
