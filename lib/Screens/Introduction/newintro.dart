import 'dart:async';
import 'package:deployslicksale/Screens/Login/createAccount.dart';
import 'package:deployslicksale/Screens/Login/signIn.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sign_button/sign_button.dart';

class AnimatedIntroPage extends StatefulWidget {
  final List<String> texts;
  final Duration typingSpeed;
  final Duration pauseDuration;

  const AnimatedIntroPage({
    Key? key,
    required this.texts,
    this.typingSpeed = const Duration(milliseconds: 80),
    this.pauseDuration = const Duration(milliseconds: 200),
  }) : super(key: key);

  @override
  State<AnimatedIntroPage> createState() => _AnimatedIntroPageState();
}

class _AnimatedIntroPageState extends State<AnimatedIntroPage> {
  String _visibleText = "";
  int _textIndex = 0;
  int _charIndex = 0;
  bool _isTyping = true;
  Timer? _timer;

  final textStyle =  GoogleFonts.spaceGrotesk(
                            textStyle: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: AppColors.testbrandStart,
                            ),
                          );

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(widget.typingSpeed, (timer) {
      setState(() {
        final currentText = widget.texts[_textIndex];

        if (_isTyping) {
          if (_charIndex < currentText.length) {
            _visibleText += currentText[_charIndex];
            _charIndex++;
          } else {
            _isTyping = false;
            _pauseThenContinue();
          }
        } else {
          if (_charIndex > 0) {
            _visibleText = _visibleText.substring(0, _charIndex - 1);
            _charIndex--;
          } else {
            _isTyping = true;
            _textIndex = (_textIndex + 1) % widget.texts.length;
          }
        }
      });
    });
  }

  void _pauseThenContinue() {
    _timer?.cancel();
    Future.delayed(widget.pauseDuration, () => _startTyping());
  }

  double _measureTextWidth(String text) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.width;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textWidth = _measureTextWidth(_visibleText);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
        
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 72,
                          height: 40,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/WhiteSlickLogo5-removebg-preview.png'), // Replace with your asset
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      
                      ],
                    ),
                  SizedBox(
                    height: 40,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_visibleText, style: textStyle),
                        Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: AppColors.testbrandStart,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Button section (always sticks to bottom)
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)),
                color: const Color.fromARGB(255, 6, 5, 92)),
            padding: const EdgeInsets.all(24),
            child: Column(
              spacing: 12,
              children: [
                buildGradientButton(
                  gradient:
                      LinearGradient(colors: [Colors.white, Colors.white]),
                  text: 'Continue with Apple',
                  border:
                      Border.all(color: const Color.fromARGB(0, 255, 255, 255)),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const CreateAccPage()));
                  },
                  width: 353,
                  height: 48,
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                buildGradientButton(
                  gradient:
                      LinearGradient(colors: [Colors.white, Colors.white]),
                  text: 'Continue with Google',
                  border:
                      Border.all(color: const Color.fromARGB(0, 255, 255, 255)),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const CreateAccPage()));
                  },
                  width: 353,
                  height: 48,
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                buildGradientButton(
                  gradient: AppColors.testbrand,
                  text: 'Create Account',
                  border:
                      Border.all(color: const Color.fromARGB(0, 255, 255, 255)),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const CreateAccPage()));
                  },
                  width: 353,
                  height: 48,
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                buildGradientButton(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.4),
                      Colors.white.withOpacity(0.38),
                    ],
                  ),
                  text: 'Sign in',
                  border: Border.all(color: const Color(0xffcacaca), width: 1),
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const SignInPage()));
                  },
                  width: 353,
                  height: 48,
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
