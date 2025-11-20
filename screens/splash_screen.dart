import 'dart:async';
import 'package:flutter/material.dart';
import 'package:topupapp/main_navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _flashController;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..forward();

    _flashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    Timer(const Duration(milliseconds: 5800), () {
      _flashController.forward();
    });

    Timer(const Duration(seconds: 7), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainNavigation()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _flashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          ...List.generate(30, (i) {
            final animation = Tween<double>(begin: -50, end: size.height + 50)
                .animate(CurvedAnimation(
              parent: _controller,
              curve: Interval(i / 30, 1, curve: Curves.easeInOut),
            ));

            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Positioned(
                  left: (i * 13) % size.width,
                  top: animation.value,
                  child: Opacity(
                    opacity: (1 - animation.value / size.height).clamp(0, 1),
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              },
            );
          }),

          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                double p = Curves.easeInOut.transform(_controller.value);

                double scale = 1 + (p * 0.25);
                double rotation = p * 10;
                double glitch = (p * 35) * (p % 0.25 > 0.125 ? -1 : 1);
                double glow = 50 + (120 * p);

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.translate(
                      offset: Offset(glitch, 0),
                      child: Opacity(
                        opacity: 0.45,
                        child: Image.asset(
                          "assets/img/logo_splashscreen.png",
                          width: 200,
                          color: Colors.red,
                          colorBlendMode: BlendMode.srcATop,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(-glitch, 0),
                      child: Opacity(
                        opacity: 0.45,
                        child: Image.asset(
                          "assets/img/logo_splashscreen.png",
                          width: 200,
                          color: Colors.cyanAccent,
                          colorBlendMode: BlendMode.srcATop,
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: scale,
                      child: Transform.rotate(
                        angle: rotation,
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blueAccent.withOpacity(0.9),
                                blurRadius: glow,
                                spreadRadius: glow / 3,
                              ),
                              BoxShadow(
                                color: Colors.purpleAccent.withOpacity(0.8),
                                blurRadius: glow / 2,
                                spreadRadius: glow / 4,
                              ),
                            ],
                          ),
                          child: Image.asset(
                            "assets/img/logo_splashscreen.png",
                            width: 200,
                          ),
                        ),
                      ),
                    ),

                    if (p > 0.8)
                      Opacity(
                        opacity: (p - 0.8) * 5,
                        child: SizedBox(
                          width: 260,
                          height: 260,
                          child: CustomPaint(painter: _LightningPainter()),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),

          AnimatedBuilder(
            animation: _flashController,
            builder: (context, child) {
              return Opacity(
                opacity: (1 - _flashController.value),
                child: Container(color: Colors.white),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LightningPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    Path lightning = Path();
    lightning.moveTo(size.width * 0.4, size.height * 0.1);
    lightning.lineTo(size.width * 0.55, size.height * 0.40);
    lightning.lineTo(size.width * 0.48, size.height * 0.40);
    lightning.lineTo(size.width * 0.62, size.height * 0.90);

    canvas.drawPath(lightning, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
