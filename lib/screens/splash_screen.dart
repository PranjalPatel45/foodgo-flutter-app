import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: Stack(
          children: [
            Align(
              alignment: const Alignment(0, -0.31),
              child: Text(
                'Foodgo',
                style: GoogleFonts.lobster(fontSize: 60, color: Colors.white),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 0,
              width: width * 0.48,
              child: Image.asset('assets/img/image 2.png'),
            ),
            Positioned(
              left: width * 0.333,
              bottom: -width * 0.015,
              width: width * 0.433,
              child: Image.asset('assets/img/image 1.png'),
            ),
          ],
        ),
      ),
    );
  }
}
