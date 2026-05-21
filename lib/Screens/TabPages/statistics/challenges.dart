import 'package:deployslicksale/Screens/TabPages/statistics/stats.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChallengesPage extends StatefulWidget {
  const ChallengesPage({Key? key}) : super(key: key);

  @override
  State<ChallengesPage> createState() => _ChallengesPageState();
}

class _ChallengesPageState extends State<ChallengesPage> {
  final DraggableScrollableController _sheetController = DraggableScrollableController();
  late ScrollController _innerScrollController;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Challenges', style: TextStyle(color: Colors.white)),),
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.purpleGradientBg,
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Gradient header with welcome text
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              
                alignment: Alignment.center,
                child: Text(
                  'Welcome! Complete challenges to unlock more agents',
                  style: CupertinoTheme.of(context)
                      .textTheme
                      .textStyle
                      .copyWith(color: CupertinoColors.white, decoration: TextDecoration.none),
                  textAlign: TextAlign.center,
                ),
              ),
              // White panel with rounded top-left, scrollable list
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(64)),
                  child: Container(
                    color: Colors.white,
                    child: ListView(
                      padding: const EdgeInsets.only(top: 24, left: 32, right: 16),
                      children: [
                        const Text('Onboarding',
                            style: TextStyle( fontWeight: FontWeight.w600,
                              fontSize: 28,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                            )),
                        const SizedBox(height: 8),
                        ChallengeCard(
                          title: 'Reach Level 2 Seller',
                          subtitle: '25/100 xp',
                          progress: 0.25,
                          progressColor: CupertinoColors.activeBlue,
                          footnote: 'Reach 100 XP to unlock Focus Agents',
                        ),
                        const SizedBox(height: 16),
                        ChallengeCard(
                          title: 'Onboarding Chat',
                          subtitle: '10/10 messages',
                          progress: 1.0,
                          progressColor: CupertinoColors.activeGreen,
                          footnote: 'Reply to 10 onboarding chat messages',
                        ),
                        const SizedBox(height: 24),
                        const Text('Hot Streaks',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                            )),
                        const SizedBox(height: 16),
                        ChallengeCard(
                          title: 'Weekly Streak',
                          subtitle: '2/7 days',
                          progress: 2 / 7,
                          progressColor: CupertinoColors.activeBlue,
                          footnote: 'Finish 1 simulation 7 days in a row',
                        ),
                        const SizedBox(height: 16),
                        ChallengeCard(
                          title: 'Close 10 Deals',
                          subtitle: '4/10 deals',
                          progress: 0.4,
                          progressColor: CupertinoColors.activeBlue,
                          footnote: 'Earn 4 credits',
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
