import 'dart:ui';

import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StatOverviewCard extends StatelessWidget {
  final String categoryName;
  final int categoryScore;
  final String scoreFeedback;
  final double pitchingProgress;
  final double influenceProgress;
  final double closingProgress;
  final double width;

  const StatOverviewCard({
    Key? key,
    required this.categoryName,
    required this.categoryScore,
    required this.scoreFeedback,
    required this.pitchingProgress,
    required this.influenceProgress,
    required this.closingProgress,
    this.width = 315,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 2,
            spreadRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
        color: CupertinoColors.systemGroupedBackground,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(64),
          bottomLeft: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
        border: Border.all(color: const Color.fromARGB(35, 1, 2, 24), width: .25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$categoryName Score",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.contrastExtreme,
              decoration: TextDecoration.none,
              fontWeight: FontWeight.normal,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            spacing: 48,
            children: [
              Text(
                "$categoryScore%",
                style: TextStyle(
                  fontSize: 30,
                  color: AppColors.ggGradeEnd,
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                scoreFeedback,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.ggGoldGradientStart,
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(categoryName == "Seller" ? "Pitching" : "Pitching",
                      style: TextStyle(fontSize: 16, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal)),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: width / 4,
                    height: 6,
                    child: LinearProgressIndicator(
                      value: pitchingProgress,
                      backgroundColor: CupertinoColors.systemGrey4,
                      color: CupertinoColors.activeBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text("${(pitchingProgress * 100).toInt()}%",
                      style: TextStyle(fontSize: 14, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal)),
                ],
              ),
              Column(
                children: [
                  Text("Influence", style: TextStyle(fontSize: 16, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal)),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: width / 4,
                    height: 6,
                    child: LinearProgressIndicator(
                      value: influenceProgress,
                      backgroundColor: CupertinoColors.systemGrey4,
                      color: CupertinoColors.activeBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text("${(influenceProgress * 100).toInt()}%",
                      style: TextStyle(fontSize: 14, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal)),
                ],
              ),
              Column(
                children: [
                  Text("Closing", style: TextStyle(fontSize: 16, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal)),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: width / 4,
                    height: 6,
                    child: LinearProgressIndicator(
                      value: closingProgress,
                      backgroundColor: CupertinoColors.systemGrey4,
                      color: CupertinoColors.activeBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text("${(closingProgress * 100).toInt()}%",
                      style: TextStyle(fontSize: 14, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BadgeCard extends StatelessWidget {
  final String primary;
  final String secondary;

  const BadgeCard({
    Key? key,
    required this.primary,
    required this.secondary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3043A7), Color(0xFF587CE1)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            primary,
            style: CupertinoTheme.of(context)
                .textTheme
                .textStyle
                .copyWith(color: CupertinoColors.white),
          ),
          Text(
            secondary,
            style: CupertinoTheme.of(context)
                .textTheme
                .textStyle
                .copyWith(color: CupertinoColors.white),
          ),
        ],
      ),
    );
  }
}
