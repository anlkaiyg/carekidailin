import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFBED9F4),
      body: SafeArea(
        child: Stack(
          children: [
            /// TITLE
            Positioned(
              top: 24,
              left: 0,
              right: 0,
              child: Center(
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Moul',
                      fontSize: 64,
                      shadows: [
                        Shadow(offset: Offset(0, 2), color: Colors.white),
                      ],
                    ),
                    children: [
                      TextSpan(
                        text: 'Care',
                        style: TextStyle(color: Color(0xFF798A20)),
                      ),
                      TextSpan(
                        text: 'Kid',
                        style: TextStyle(color: Color(0xFF4E7EAF)),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// BULLETS
            Positioned(
              top: 130,
              left: 36,
              right: 36,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _BulletText(
                    'Simple lessons that help you\ncare for a child.',
                  ),
                  SizedBox(height: 16),
                  _BulletText('Short interactive courses\neasy to understand.'),
                  SizedBox(height: 16),
                  _BulletText('Practical knowledge\nfor real-life situations.'),
                ],
              ),
            ),

            /// WHITE CURVE
            Positioned(
              bottom: -5,
              left: 0,
              right: 0,
              child: Container(
                height: h * 0.25,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.elliptical(600, 350),
                  ),
                ),
              ),
            ),

            /// BUNNY
            Positioned(
              bottom: h * 0.25,
              left: -20,
              right: 60,
              child: Center(
                child: Image.asset(
                  'assets/images/bunnyy.png',
                  width: w * 0.95,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            /// BUTTON
            Positioned(
              bottom: 56,
              left: w * 0.1,
              right: w * 0.1,
              child: SizedBox(
                height: 64,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF677712),
                    elevation: 15,
                    shadowColor: const Color(0xFF485504),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// BULLET
class _BulletText extends StatelessWidget {
  final String text;
  const _BulletText(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 14,
          height: 14,
          margin: const EdgeInsets.only(top: 6),
          decoration: const BoxDecoration(
            color: Color(0xFF677712),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 18,
              height: 1.4,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
