
import 'package:deployslicksale/Screens/Login/signIn.dart';
import 'package:deployslicksale/Screens/Onboarding/newOnboarding.dart';
import 'package:deployslicksale/Screens/Onboarding/onboarding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sign_button/sign_button.dart';
import '../TabPages/navigator.dart';
import 'package:deployslicksale/theme/colors.dart';

class CreateAccPage extends StatefulWidget {
  const CreateAccPage({Key? key}) : super(key: key);

  @override
  State<CreateAccPage> createState() => _CreateAccPageState();
}

class _CreateAccPageState extends State<CreateAccPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // You can change the background color, or replace it with your own gradient.
    return Scaffold(
      backgroundColor: AppColors.currentBackground, // Light background color
      body: SingleChildScrollView(
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header / Title Section

            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 24, top: 48, bottom: 24),
              decoration: BoxDecoration(
                color: Colors
                    .white, // Change this to your preferred header background color
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(56),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SlickSale',
                    style: GoogleFonts.spaceGrotesk(
                            textStyle: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: AppColors.testbrandStart,
                            ),
                          ),
                    textAlign: TextAlign.left,
                  ),
                  
                  Text(
                    'Create account',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.black87,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // Email TextField
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,

                      labelText: "Full Name",
                      labelStyle: const TextStyle(color: Colors.grey),
                      //  hintText: "ngocdang@email.com",
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(CupertinoIcons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ), // This border will be used when the TextField is enabled and not focused.
                       enabledBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(16),
                        borderSide:
                         const BorderSide(color: Color.fromRGBO(9, 8, 8, 0.279), width: 0.35),
                       ),
                    //  This border will be used when the TextField is focused.
                        focusedBorder: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(16),
                       borderSide:
                         const BorderSide(color: Color.fromRGBO(9, 8, 8, 0.597), width: 1),
                       ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 16),

                  //email
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,

                      labelText: "Email",
                      labelStyle: const TextStyle(color: Colors.grey),
                      //  hintText: "ngocdang@email.com",
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(CupertinoIcons.mail),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ), // This border will be used when the TextField is enabled and not focused.
                       enabledBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(16),
                        borderSide:
                         const BorderSide(color: Color.fromRGBO(9, 8, 8, 0.279), width: 0.35),
                       ),
                    //  This border will be used when the TextField is focused.
                        focusedBorder: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(16),
                       borderSide:
                         const BorderSide(color: Color.fromRGBO(9, 8, 8, 0.597), width: 1),
                       ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 16),

                  // Password TextField
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Password",
                      labelStyle: const TextStyle(color: Colors.grey),
                      //  hintText: "********",
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(CupertinoIcons.lock),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ), // This border will be used when the TextField NOT focused.
                       enabledBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(16),
                        borderSide:
                         const BorderSide(color: Color.fromRGBO(9, 8, 8, 0.279), width: 0.35),
                       ),
                    //  This border will be used when the TextField is focused.
                        focusedBorder: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(16),
                       borderSide:
                         const BorderSide(color: Color.fromRGBO(9, 8, 8, 0.597), width: 1),
                       ),
                    
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Sign In Button
                  buildGradientButton(
                    gradient: AppColors.testbrand,
                    text: 'Create Account',
                    border: Border.all(
                        color: const Color.fromARGB(0, 202, 202, 202)),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => OnboardingFlowPage()));
                    },
                    boxShadow: [BoxShadow(
                        color: Colors.black.withOpacity(
                            0.3), // shadow color; adjust opacity as needed
                        blurRadius: 8, // how blurry the shadow should be
                        offset: const Offset(
                            0, 2)), // x and y offset of the shadow,),
                             BoxShadow(
                        color: Colors.black.withOpacity(
                            0.1), // shadow color; adjust opacity as needed
                        blurRadius: 8, // how blurry the shadow should be
                        offset: const Offset(
                            0, 4))], // x and y offset of the shadow,),
                    width: 295,
                    height: 48,
                    textStyle: const TextStyle(
                      fontSize: 17,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),

                  // Forgot Password
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const TabPages()));
                    },
                    child: const Text(
                      "Or create an account with",
                      style: TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Social Login Buttons
                  // sign_button is in your pubspec => use: `import 'package:sign_button/sign_button.dart';`
                  Column(
                    children: [
                      SignInButton(elevation: 1.25,
                          width: 210,
                        buttonType: ButtonType.google,
                        btnText: 'Sign up with Google',
                        onPressed: () {
                          Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ChatOnboardingPage()));
                        },
                        buttonSize: ButtonSize.small, // Adjust if needed
                      ),
                    // const SizedBox(height: 16),
                      // Facebook Sign In
                      SignInButton(
                       width: 210,
                        buttonType: ButtonType.facebook,
                        btnText: 'Sign up with Facebook',
                        onPressed: () {
                          // TODO: Handle Facebook sign-in
                        },
                        buttonSize: ButtonSize.small,
                      ),
                     // const SizedBox(width: 16),
                      // Apple Sign In
                      SignInButton(
                    width: 210,
                        buttonType: ButtonType.apple,
                        btnText: 'Sign up with Apple',
                        onPressed: () {
                          // TODO: Handle Apple sign-in
                        },
                        buttonSize: ButtonSize.small,
                      ),
                    ],
                  ),

                  const SizedBox(height: 52),

                  // Sign Up Prompt
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(color: Colors.black54),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SignInPage()));
                        },
                        child: const Text(
                          "Log in",
                          style: TextStyle(
                            color: Color(0xFF3043A7),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}