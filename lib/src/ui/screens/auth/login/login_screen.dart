import 'package:flutter/material.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/auth/login/components/animated_login_card.dart';


class LoginScreen extends StatelessWidget {
  static const String route = "login";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 40),

                // Center the Hero horizontally
                Center(
                  child: Hero(
                    tag: "heroLogo",
                    child: IntrinsicWidth(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(Assets.imagesBigLogoPartEng, width: 100, height: 100,),
                         // const SizedBox(width: 6),
                          Image.asset(
                            Assets.imagesBigLogoPartStar,
                            width: 100,
                            height: 100,
                          ),
                         // const SizedBox(width: 6),
                          Image.asset(Assets.imagesBigLogoPartAr, width: 100, height: 100,),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 60),

                AnimatedLoginCard()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
