import 'package:deployslicksale/Models/Data/agentCardData.dart';
import 'package:deployslicksale/Models/agentCardModel.dart';
import 'package:deployslicksale/Screens/CallUI/meetingCallUI.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:deployslicksale/Widgets/agentCards.dart';

//redo textfield
//redo button logic

// A simple radial chart widget to mimic the "Selling 72%" ring.
// In a real app, you might use a package like flutter_chart, syncfusion_flutter_charts, etc.
class SimpleRadialChart extends StatelessWidget {
  final double percentage; // e.g. 0.72 for 72%
  final double size;

  const SimpleRadialChart({
    Key? key,
    required this.percentage,
    this.size = 60,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle (gray)
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CupertinoColors.systemGrey5,
            ),
          ),
          // Colored arc representing the current percentage
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: percentage),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) {
              return CustomPaint(
                painter: _ArcPainter(value, CupertinoColors.activeBlue),
                child: Container(),
              );
            },
          ),
          // Percentage text
          Text(
            "${(percentage * 100).toInt()}%",
            style: const TextStyle( decoration: TextDecoration.none,
              fontSize: 14,
              color: CupertinoColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double percentage; // Value between 0.0 and 1.0
  final Color color;

  _ArcPainter(this.percentage, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 6.0;
    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);

    // Draw background arc (0% to 100%)
    final backgroundPaint = Paint()
      ..color = CupertinoColors.systemGrey4
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw foreground arc from 0 to [percentage]
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // The arc angle is (percentage of full circle) * 2π
    final sweepAngle = 2 * 3.14159265359 * percentage;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159265359 / 2, // start angle (rotate so arc begins at top)
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter oldDelegate) =>
      oldDelegate.percentage != percentage;
}

// Main dashboard page with iOS styling
class DashboardPage extends StatelessWidget {
  final VoidCallback onViewStats;
  final VoidCallback onViewAgents;

  const DashboardPage({
    Key? key,
    required this.onViewStats,
    required this.onViewAgents,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.currentBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //        const Text(
              //        "Your selling improved 12% this week",
              //      style: TextStyle(fontSize: 16, color: AppColors.contrastExtreme, decoration: TextDecoration.none, fontWeight: FontWeight.normal),
              //  ),
              const SizedBox(height: 16),

              // Overview

              // Practice
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Today's Practice",
                      style: TextStyle(
                          fontSize: 16,
                          color: AppColors.contrastExtreme,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.normal)),
                  GestureDetector(
                    onTap: onViewAgents,
                    child: const Text("View Agents",
                        style: TextStyle(
                            fontSize: 16,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Center(
                  child: buildAgentCard(context, AgentType.fullSalesMeeting,
                      width: 346)),

              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Overview",
                      style: TextStyle(
                          fontSize: 16,
                          color: AppColors.contrastExtreme,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.normal)),
                  GestureDetector(
                    onTap: onViewStats,
                    child: const Text("View Stats",
                        style: TextStyle(
                            fontSize: 16,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildOverviewCard(),
              const SizedBox(height: 32),
              const Text("Recent Simulations",
                  style: TextStyle(
                      fontSize: 16,
                      color: AppColors.contrastExtreme,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.normal)),
              const SizedBox(height: 8),
              _buildRecentSimulationsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGroupedBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    children: [
                      Icon(CupertinoIcons.checkmark, size: 18),
                      SizedBox(width: 6),
                      Text("22%",
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.normal)),
                      SizedBox(width: 4),
                      Text("Close Rate",
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.normal)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(CupertinoIcons.phone_fill, size: 18),
                      SizedBox(width: 6),
                      Text("9",
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.normal)),
                      SizedBox(width: 4),
                      Text("Calls",
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.normal)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(CupertinoIcons.flame, size: 18),
                      SizedBox(width: 6),
                      Text("4",
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.normal)),
                      SizedBox(width: 4),
                      Text("day hot streak",
                          style: TextStyle(
                              fontSize: 16,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.normal)),
                    ],
                  ),
                ],
              ),
              const SimpleRadialChart(percentage: 0.72, size: 64),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Strength
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.check_mark,
                        color: AppColors.contrastExtreme),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        'Strong objection handler',
                        style: TextStyle(
                            fontSize: 16,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal),
                      ),
                    ),
                  ],
                ),
              ),
              // Percentile
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('27.12%',
                        style: TextStyle(
                            fontSize: 16,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                    Text('Percentile Salespeople',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                  ],
                ),
              ),
              // Estimated Income
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('225K',
                        style: TextStyle(
                            fontSize: 16,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                    Text('Estimated Income',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.normal)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSimulationsList() {
    final items = [
      {"title": "Sales Call", "subtitle": "Andrew | Salesforce CEO"},
      {"title": "Cold Call", "subtitle": "Ben | Oracle SDR Manager"},
      {"title": "Follow-up", "subtitle": "Chloe | Amazon Sr. Mgr"},
    ];

    return Column(
      children: items.map((item) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: CupertinoColors.secondarySystemGroupedBackground,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Text(item["title"]![0]),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item["title"]!,
                      style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.contrastExtreme,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.normal)),
                  Text(item["subtitle"]!,
                      style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.contrastExtreme,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.normal)),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
