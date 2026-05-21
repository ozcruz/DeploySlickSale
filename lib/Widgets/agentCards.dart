import 'package:deployslicksale/Screens/CallUI/meetingCallUI.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// CARD STRUCTURES
Widget buildPracticeCard(BuildContext context, double cardWidths, String pic, String title, String subtitle, VoidCallback onPressed, ) {
  double cardWidth = cardWidths;
  const double imageHeight = 140;

  return GestureDetector(
    onTap: onPressed, 
    //  Navigator.of(context, rootNavigator: true).push(
      //  CupertinoPageRoute(builder: (_) => const MeetingCallUI()),
      //);
    
    child: Container( width: cardWidth,
      // total height = image + body
      height: imageHeight + 85,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        topRight: Radius.circular(36),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
        // ← Add your shadow here
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 4,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(12),
        topRight: Radius.circular(36),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
        child: SizedBox(
          width: cardWidth,
          // total height = image + body
          height: imageHeight + 85,
          child: Column(
            children: [
              // ─── Top: image with overlay & icons ───────────────────
              SizedBox(
                width: cardWidth,
                height: imageHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [ Container(width: cardWidth, decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/$pic'), fit: BoxFit.cover)),),
                    // 1️⃣ Raw Image
                
      
                    // 2️⃣ Gradient Overlay
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          stops: [0.3, 0.9],
                          colors: [
                            Color.fromARGB(146, 17, 9, 67),
                            Color.fromARGB(159, 78, 14, 15),
                          ],
                        ),
                      ),
                    ),
      
                    // 3️⃣ Practice Icons at bottom
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                       //   _buildPracticeIcon(CupertinoIcons.phone_fill, "Call"),
                         // _buildPracticeIcon(CupertinoIcons.person_crop_circle, "Persona"),
                          _buildPracticeIcon(CupertinoIcons.cube_box, "Product"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      
              // ─── Bottom: white card body ────────────────────────────
              Container(
                width: cardWidth,
                height: 85,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column( mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text(title,
                   //   "Full Sales Meeting Simulation",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.contrastExtreme,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.none,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text( subtitle,
                   //   "Fully customize your prospect and sell any product masterfully.",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.contrastExtreme,
                        decoration: TextDecoration.none, fontWeight: FontWeight.normal
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _buildPracticeIcon(IconData icon, String label) {
  return Column(
    children: [
      Icon(icon, color: Colors.white),
      const SizedBox(height: 4),
      Text(label,
          style: const TextStyle(
              fontSize: 16,
              color: AppColors.bgUltraLight,
              decoration: TextDecoration.none,
              fontWeight: FontWeight.normal)),
    ],
  );
}
Widget buildFocusCard(BuildContext context, double cardWidths, String pic, String title, String subtitle, VoidCallback onPressed,) {
  const double cardWidth = 220;
  const double imageHeight = 140;

  return GestureDetector(
    onTap: () {
     onPressed();
    },
    child: Container( width: cardWidth,
      // total height = image + body
      height: imageHeight + 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        topRight: Radius.circular(36),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
        // ← Add your shadow here
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 1,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(12),
        topRight: Radius.circular(36),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
        child: SizedBox(
          width: cardWidths,
          // total height = image + body
          height: imageHeight + 80,
          child: Column(
            children: [
              // ─── Top: image with overlay & icons ───────────────────
              SizedBox(
                width: cardWidths,
                height: imageHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [ Container(width: cardWidths, decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/$pic'), fit: BoxFit.cover)),),
                    // 1️⃣ Raw Image
                
      
                    // 2️⃣ Gradient Overlay
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          stops: [0.3, 0.9],
                          colors: [
                            Color.fromARGB(146, 17, 9, 67),
                            Color.fromARGB(159, 78, 14, 15),
                          ],
                        ),
                      ),
                    ),
      
                  ],
                ),
              ),
      
              // ─── Bottom: white card body ────────────────────────────
              Container(
                width: cardWidths,
                height: 80,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column( mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.contrastExtreme,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.none,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.contrastExtreme,
                        decoration: TextDecoration.none, fontWeight: FontWeight.normal
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}



  
