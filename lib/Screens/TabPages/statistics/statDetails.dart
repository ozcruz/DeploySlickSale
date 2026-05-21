import 'dart:ui';

import 'package:deployslicksale/Widgets/statCards.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StatsDetailPage extends StatefulWidget {
  const StatsDetailPage({Key? key}) : super(key: key);

  @override
  State<StatsDetailPage> createState() => _StatsDetailPageState();
}

class _StatsDetailPageState extends State<StatsDetailPage> {
  final List<String> _categories = [
    "Report",
    "Qualifying",
    "Influence",
    "Objections",
    "Presentation",
    "Closing",
  ];
  int _selectedCategoryIndex = 0;
  final Map<String, List<String>> _subCategoryMap = {
    "Qualifying": ["Pitch", "Discovery", "Pain Points", "Payoff"],
    "Presentation": ["Engaging", "Value-building", "Structure", "Time"],
    "Objections": ["Discovery", "Reframe", "Persuasiveness"],
    "Influence": [
      "Awareness",
      "Control",
      "Gap-creation",
      "Trust",
      "Challenging"
    ],
    "Closing": ["Timing", "Negotiation", "Calibration"],
    // If "Report" is a placeholder or something else, add sub-stats if needed:
    "Report": [],
  };
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  // We'll capture the inner scroll controller so we can reset its offset
  late ScrollController _innerScrollController;
  @override
  Widget build(BuildContext context) {
    final category = _categories[_selectedCategoryIndex];
    final subCategories = _subCategoryMap[category] ?? [];

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text("Details", style: TextStyle(color: Colors.white),),),
      backgroundColor: Colors.transparent, // purple
      child: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.orgrad,
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1️⃣ Pinned category selector
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 72),
                  SizedBox(
                    height: 45,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (ctx, i) {
                        final sel = i == _selectedCategoryIndex;
                        return GestureDetector(
                          onTap: () {
                            setState(() => _selectedCategoryIndex = i);
                            // No sheet controller, just setState
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(_categories[i],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: sel ? CupertinoColors.white : CupertinoColors.black,
                                  decoration: TextDecoration.none,
                                )),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              // 2️⃣ White panel container with scrollable stats
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(topRight: Radius.circular(64)),
                  child: Container(
                    color: Colors.white,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Text(
                          category,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 28,
                            color: AppColors.contrastExtreme,
                            decoration: TextDecoration.none,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Today, ${DateTime.now().day} ${_monthName(DateTime.now().month)} ${DateTime.now().year}",
                          style: const TextStyle(
                              fontSize: 16, color: AppColors.contrastExtreme, decoration: TextDecoration.none),
                        ),
                        const SizedBox(height: 16),
                        // — sub-stats
                        if (subCategories.isNotEmpty)
                          ...subCategories.map((sub) => _buildProgressItem(sub))
                        else
                          const Text("No sub-categories for this section.",
                              style: TextStyle(
                                  fontSize: 16, color: AppColors.contrastExtreme, decoration: TextDecoration.none)),
                        const SizedBox(height: 24),
                        // — overview
                        if (category != "Report") ...[
                          const Text(
                            "Overview",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 28,
                              color: AppColors.contrastExtreme,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          const SizedBox(height: 16),
                          StatOverviewCard(
                              categoryName: 'Seller',
                              categoryScore: 22,
                              scoreFeedback: 'Good',
                              pitchingProgress: 0.72,
                              influenceProgress: 0.75,
                              closingProgress: 0.68),
                        ],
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

  Widget _buildProgressItem(String sub) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(sub,
              style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.contrastExtreme,
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.normal)),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.5,
              backgroundColor: CupertinoColors.systemGrey4,
              valueColor: AlwaysStoppedAnimation(const Color(0xFF3043A7)),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 16),
        ],
      );

  static String _monthName(int m) => [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ][m - 1];
}