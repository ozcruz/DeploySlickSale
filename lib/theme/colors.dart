import 'package:flutter/material.dart';

class AppColors {
  // Current Background
  static const currentBackground = Color.fromRGBO(250, 250, 255, 1);
  // CURRENT THEME: 170b60, 3043a7
  // Gradients
  // Orgrad: 3043A7 / B84457
  static const orgradStart = Color(0xFF3043A7);
  static const orgradEnd = Color(0xFFB84457);
  static const orgrad = LinearGradient(
    colors: [orgradStart, orgradEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight, 
  );

  // Light blue grad: 5B8CFF / 2B50C4
  static const lightBlueGradStart = Color(0xFF5B8CFF);
  static const lightBlueGradEnd = Color(0xFF2B50C4);
  static const lightBlueGrad = LinearGradient(
    colors: [lightBlueGradStart, lightBlueGradEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ); 

  // Orange grad1: FF914D / D64123
  static const orangeGrad1Start = Color(0xFFFF914D);
  static const orangeGrad1End = Color(0xFFD64123);
  static const orangeGrad1 = LinearGradient(
    colors: [orangeGrad1Start, orangeGrad1End],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Purple Gradient Button: 6C63FF / 4834D4
  static const purpleGradientButtonStart = Color(0xFF6C63FF);
  static const purpleGradientButtonEnd = Color(0xFF4834D4);
  static const purpleGradientButton = LinearGradient(
    colors: [purpleGradientButtonStart, purpleGradientButtonEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const purpleGradientBg = LinearGradient(
    colors: [purpleGradientButtonStart, purpleGradientButtonEnd],
    begin: Alignment.topLeft,
    end: Alignment.centerRight,
  );

  // Gg grade: 6F8FEA / 474AD9
  static const ggGradeStart = Color(0xFF6F8FEA);
  static const ggGradeEnd = Color(0xFF474AD9);
  static const ggGrade = LinearGradient(
    colors: [ggGradeStart, ggGradeEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  // Light blue gradient: 4C6EF5 / 3747B3
  static const lightBlueGradientStart = Color(0xFF4C6EF5);
  static const lightBlueGradientEnd = Color(0xFF3747B3);
  static const lightBlueGradient = LinearGradient(
    colors: [lightBlueGradientStart, lightBlueGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Testbrand: 3C6FF7 / 3043A7
  static const testbrandStart = Color(0xFF3C6FF7);
     static const testbrandEnd = Color(0xFF2743CD); // medium brand blue
  static const testbrand = LinearGradient(
    colors: [testbrandStart, testbrandEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Testbrand Alt (purple badge vibe): 6C63FF / 4834D4
  static const testbrandAltStart = Color(0xFF6FA9FF);
  static const testbrandAltEnd   = Color(0xFF3557D5);
  static const testbrandAlt = LinearGradient(
    colors: [testbrandAltStart, testbrandAltEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  // Ggstat: 1FAD3E / 41DD3C
  static const ggstatStart = Color(0xFF1FAD3E);
  static const ggstatEnd = Color(0xFF41DD3C);
  static const ggstat = LinearGradient(
    colors: [ggstatStart, ggstatEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  // Extras
  // Gg - gold gradient: C89100 / E1C783 (84% stop)
  static const ggGoldGradientStart = Color(0xFFC89100);
  static const ggGoldGradientEnd = Color(0xFFE1C783);
  static const ggGoldGradient = LinearGradient(
    colors: [ggGoldGradientStart, ggGoldGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // G - green gradient: 4CAF50 / 77DA74
  static const gGreenGradientStart = Color(0xFF4CAF50);
  static const gGreenGradientEnd = Color(0xFF77DA74);
  static const gGreenGradient = LinearGradient(
    colors: [gGreenGradientStart, gGreenGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  //*** blues */
  // BG ultralight - EBF4FF
  static const bgUltraLight = Color(0xFFEBF4FF);

  // BlueBG - D1E5FB
  static const blueBG = Color(0xFFD1E5FB);

  // secondaryCardBG - AFCDF5
  static const secondaryCardBG = Color(0xFFAFCDF5);

  // Inactive buttons / text - 8AB4EF
  static const inactiveButtonsText = Color(0xFF8AB4EF);

  // Active elements or buttons - 658CE8
  static const activeElements = Color(0xFF658CE8);

  // Primary Action buttons - 3043A7
  static const primaryAction = Color(0xFF3043A7);
  static const primaryAction2 = Color(0xff170b60,);
  // Secondary text - 36499A
  static const secondaryText = Color(0xFF36499A);

  // Emphasized text - 273675
  static const emphasizedText = Color(0xFF273675);

  // Grey Text - 111E32
  static const greyText = Color(0xFF111E32);

  // Contrast extreme - 010218
  static const contrastExtreme = Color(0xFF010218);

  // Apple blue - 007AFF
  static const appleBlue = Color(0xFF007AFF);

  // *********Greens
  // GreenBG - D8F8D3
  static const greenBG = Color(0xFFD8F8D3);

  // Interactive buttons - A9E69A
  static const interactiveButtons = Color(0xFFA9E69A);

  // Subtle CTA - 7BD77B
  static const subtleCTA = Color(0xFF7BD77B);

  // Main Cat (apple) - 6CD76E
  static const mainCatApple = Color(0xFF6CD76E);

  // Subtle highlights - 68A84E
  static const subtleHighlights = Color(0xFF68A84E);

  // Larger CTAs, emphasized text - 4B8E44
  static const largerCTAs = Color(0xFF4B8E44);

  // Primary btn or interactive text - 4CAF50
  static const primaryBtnInteractive = Color(0xFF4CAF50);

  // Text on light bg (Greens) - 0F2F0F
  static const textOnLightBG = Color(0xFF0F2F0F);

  // *********Reds
  // RedBG - FFEBEB
  static const redBG = Color(0xFFFFEBEB);

  // Callout or accents - FFB3B3
  static const calloutAccents = Color(0xFFFFB3B3);

  // Highlight buttons or interactive text - FF8F80
  static const highlightButtons = Color(0xFFFF8F80);

  // Primary cta elements - FF3B30
  static const primaryCTA = Color(0xFFFF3B30);

  // Destructive action - F00A0A
  static const destructiveAction = Color(0xFFF00A0A);

  // Error state or serious - D40000
  static const errorState = Color(0xFFD40000);

  // Critical error or fatal - 9C0000
  static const criticalError = Color(0xFF9C0000);

  // Text on light bg (Reds) - 390000
  static const redTextOnLightBG = Color(0xFF390000);
}

//later transfer this function to a seperate file and only import where needed
Widget buildGradientButton({
  required Gradient gradient,
  required String text,
  required VoidCallback onPressed,
  required Border border,
 List <BoxShadow>? boxShadow,
  double width = double.infinity,
  double height = 48.0,
  BorderRadius borderRadius = const BorderRadius.all(Radius.circular(24)),
  TextStyle textStyle = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  ),
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration( border: border,
     boxShadow: boxShadow,
      gradient: gradient,
      borderRadius: borderRadius,
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onPressed,
        child: Center(
          child: Text(text, style: textStyle),
        ),
      ),
    ),
  );
}