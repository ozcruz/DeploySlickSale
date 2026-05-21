import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:deployslicksale/theme/colors.dart';
import '../Login/createAccount.dart';
import '../Login/signIn.dart';
import 'package:google_fonts/google_fonts.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({Key? key}) : super(key: key);

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _numPages = 4;

  // Example texts for each page – change as needed.
  final List<String> pageTitles = [
    'Welcome',
    'Discover',
    'Innovate',
    'Achieve'
  ];

  final List<String> pageSubtexts = [
    'Generating revenue has never been easier with AI',
    'Experience seamless sales interactions',
    'Revolutionizing your sales game with AI',
    'Turn leads into opportunities effortlessly'
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Define the colors you want to use.
    const Color primaryColor = AppColors.primaryAction; // Deep blue
    const Color secondaryColor = AppColors.orgradEnd; // Reddish

    return Scaffold(
      body: Stack(
        children: [
          // Background Image.
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    'assets/slicksale_bg.jpg'), // Replace with your asset
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Gradient Overlay for tinted effect.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryColor.withOpacity(0.7),
                  secondaryColor.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0, 0.85],
              ),
            ),
          ),

          // Main content using SafeArea.
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 57),
                // Optionally, add some space or a logo at the top.
                SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 72,
                          height: 40,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/WhiteSlickLogoCC.png'), // Replace with your asset
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          'SlickSale',
                          style: GoogleFonts.spaceGrotesk(
                            textStyle: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: AppColors.currentBackground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Use Expanded to let the PageView fill available space.
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _numPages,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pageTitles[index],
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      color: const Color(0xffEBF4FF),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 36),
                            ),
                            //const SizedBox(height: 0),
                            Text(
                              pageSubtexts[index],
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: AppColors.bgUltraLight,
                                    fontSize: 20,
                                  ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // SmoothPageIndicator.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: _numPages,
                    effect: CustomizableEffect(
                      activeDotDecoration: DotDecoration(
                        width: 7.0,
                        height: 7.0,
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(3.5),
                      ),
                      dotDecoration: DotDecoration(
                        width: 7.0,
                        height: 7.0,
                        color: CupertinoColors.black.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(3.5),
                      ),
                      spacing: 6.0,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Sign In Button.
                buildGradientButton(
                  gradient: AppColors.testbrand,
                  text: 'Create Account',
                  border:
                      Border.all(color: const Color.fromARGB(0, 255, 255, 255)),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CreateAccPage()));
                  },
                  width: 353,
                  height: 48,
                  textStyle: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                // Create Account Button.
                buildGradientButton(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.4),
                      Colors.white.withOpacity(0.38)
                    ],
                  ),
                  text: 'Sign in',
                  border: Border.all(color: const Color(0xffcacaca), width: 1),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SignInPage()));
                  },
                  width: 353,
                  height: 48,
                  textStyle: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
