import 'package:deployslicksale/Screens/TabPages/statistics/challenges.dart';
import 'package:deployslicksale/Screens/TabPages/statistics/statDetails.dart';
import 'package:deployslicksale/Widgets/statCards.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChallengeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final double progress;
  final Color progressColor;
  final String footnote;

  const ChallengeCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.progressColor,
    required this.footnote,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 1),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none)),
              Text(subtitle, style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: CupertinoColors.systemGrey4,
              valueColor: AlwaysStoppedAnimation(progressColor),
            ),
          ),
          const SizedBox(height: 4),
          Text(footnote, style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none)),
        ],
      ),
    );
  }
}

class StatsPage extends StatelessWidget {
  const StatsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PROFILE & BADGES
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Andrea',
                        style: CupertinoTheme.of(context)
                            .textTheme
                            .navTitleTextStyle
                            .copyWith(fontWeight: FontWeight.bold, decoration: TextDecoration.none),
                      ),
                      Text(
                        'Sales Director',
                        style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none),
                      ),
                      Text(
                        'Real Estate',
                        style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BadgeCard(primary: 'Level 2 Seller', secondary: '225 xp'),
                  SizedBox(width: 12),
                  BadgeCard(
                      primary: 'Qualify Master', secondary: 'Objection Ninja'),
                ],
              ),
              const SizedBox(height: 24),

              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    CupertinoPageRoute(builder: (_) => const ChallengesPage()),
                  );
                },
                child: _buildNextChallengeCard(context),
              ),
              const SizedBox(height: 24),

              // Overview
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Report",
                      style: TextStyle(
                          fontSize: 16,
                          color: AppColors.contrastExtreme,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.normal)),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        CupertinoPageRoute(
                          builder: (ctx) => const StatsDetailPage(),
                        ),
                      );
                    },
                    child: const Text("View Details",
                        style: TextStyle(
                            fontSize: 16,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              StatOverviewCard(
                categoryName: 'Seller',
                categoryScore: 72,
                scoreFeedback: 'Good',
                pitchingProgress: 0.72,
                influenceProgress: 0.75,
                closingProgress: 0.68,
              ),
              const SizedBox(height: 20),
              const Text("Moving Forward",
                  style: TextStyle(
                      fontSize: 16,
                      color: AppColors.contrastExtreme,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.normal)),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

 

  Widget _buildNextChallengeCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 2,
            spreadRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Next Challenge',
                  style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none)),
              Icon(CupertinoIcons.right_chevron,
                  color: CupertinoColors.inactiveGray),
            ],
          ),
          SizedBox(height: 4),
          Text('Finish 1 simulation 7 days in a row',
              style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none)),
          SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 5 / 7,
              minHeight: 6,
              backgroundColor: CupertinoColors.systemGrey4,
              valueColor: AlwaysStoppedAnimation(Color(0xFF3043A7)),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Text('5/7 days',
                style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(decoration: TextDecoration.none)),
          ),
        ],
      ),
    );
  }
}

