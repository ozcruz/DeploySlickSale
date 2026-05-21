import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({Key? key}) : super(key: key);
  
  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  // Move the PageController and the current page index to the state.
  final PageController _pageController = PageController();
  int _currentPage = 0;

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

  // Build method with background, overlay, and content.
  @override
  Widget build(BuildContext context) {
    // Define colors
    const Color primaryColor = Color(0xFF3043A7);  // Deep blue
    const Color secondaryColor = Color(0xFFB84457); // Reddish

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/slicksale_bg.jpg'), // Your background image
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Gradient Overlay for tinted effect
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
          // Main Content
          SafeArea(
            child: Column(
              children: [
                const Spacer(),
                // (Optional) Logo / App Name
                Text(
                  'SlickSale',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                // PageView that holds the changing content
                SizedBox(
                  height: 120,  // Adjust height as needed
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    children: List.generate(4, (index) {
                      // Each page can have its own content.
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pageTitles[index],
                              textAlign: TextAlign.left,
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    color: const Color(0xffEBF4FF),
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              pageSubtexts[index],
                              textAlign: TextAlign.left,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
                const Spacer(flex: 2),
                // SmoothPageIndicator updates automatically as PageView scrolls
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: 4,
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
                const SizedBox(height: 8),
                // Sign In Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signIn');
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Create Account Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/createAccount');
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      side: BorderSide(color: Colors.white.withOpacity(0.8)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}