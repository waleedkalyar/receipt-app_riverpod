import 'package:flutter/material.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/auth/login/login_screen.dart';


class SplashScreen extends StatefulWidget {
  static const route = 'splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _slideController;
  late AnimationController _alphaController;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _alphaController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    Future.delayed(const Duration(milliseconds: 800), () {
      _alphaController.forward(); // fade in rigid views
    });

    _scaleController.forward();

    Future.delayed(const Duration(milliseconds: 1700), () {
      _slideController.forward();
    });

    Future.delayed(const Duration(milliseconds: 3200), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 900),
          pageBuilder: (_, __, ___) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _alphaController,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  decoration: BoxDecoration(
                      color: appBlue.withValues(alpha: 0.15), // light alpha color
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(220),bottomRight: Radius.circular(220))
                  ),
                  width: screenWidth,
                  height: MediaQuery.of(context).size.height*0.6,

                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: FadeTransition(
              opacity: _alphaController,
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  decoration: BoxDecoration(
                    color: appBlue.withValues(alpha: 0.1), // light alpha color
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(160))
                  ),
                  width: screenWidth * 0.5,
                  height: 300,

                ),
              ),
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _scaleController,
              builder: (_, __) {
                final scale = Tween(begin: 0.1, end: 1.0)
                    .animate(CurvedAnimation(
                  parent: _scaleController,
                  curve: Curves.easeOutExpo,
                ))
                    .value;

                final star = Image.asset(
                  Assets.imagesBigLogoPartStar,
                  width: 120,
                  height: 120,
                );

                // Step 1 → Only Star
                if (_slideController.value == 0) {
                  return Transform.scale(scale: scale, child: star);
                }

                // Step 2 → Full Logo Layout with slide animation
                final rowWithAnimation = FittedBox(
                  fit: BoxFit.none, // ensures row stays centered
                  child: IntrinsicWidth(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        SlideTransition(
                          position: Tween<Offset>(
                              begin: const Offset(-1.2, 0), end: Offset.zero)
                              .animate(CurvedAnimation(
                              parent: _slideController, curve: Curves.easeOut)),
                          child: Image.asset(Assets.imagesBigLogoPartEng, width: 120, height: 120,),
                        ),
                     //   const SizedBox(width: 12),
                        star,
                      //  const SizedBox(width: 12),
                        SlideTransition(
                          position: Tween<Offset>(
                              begin: const Offset(1.2, 0), end: Offset.zero)
                              .animate(CurvedAnimation(
                              parent: _slideController, curve: Curves.easeOut)),
                          child: Image.asset(Assets.imagesBigLogoPartAr, width: 120, height: 120,),
                        ),
                      ],
                    ),
                  ),
                );

                // Hero with Material to preserve text styles
                return Hero(
                  tag: "heroLogo",
                  flightShuttleBuilder: (context, animation, direction, fromContext, toContext) {
                    return toContext.widget; // ensures stable center alignment
                  },
                  child: Center(
                    child: rowWithAnimation,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}










