import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';

import 'agents.dart';
import 'dashboard.dart';
import 'settings.dart';
import 'statistics/stats.dart';

// the main homepage with the tabs



class TabPages extends StatefulWidget {
  const TabPages({Key? key}) : super(key: key);

  @override
  State<TabPages> createState() => _TabPagesState();
}

class _TabPagesState extends State<TabPages> {
  final CupertinoTabController _controller = CupertinoTabController();

  @override
  Widget build(BuildContext context) {
    return CupertinoTheme( data: CupertinoTheme.of(context).copyWith(
    primaryColor: AppColors.testbrandEnd,  // whatever color you want //* THE YELLOW UNDERLINE MAY BE AN ERROR ABOUT THE SCAFFOLD, TRY TO REMOVE THE CUPERTINOTHEME AND SEE WHAT HAPENS
  ),
      child: CupertinoTabScaffold(
        controller: _controller,
        tabBar: CupertinoTabBar(
          activeColor: const Color(0xFF3043A7),
          inactiveColor: CupertinoColors.systemGrey,
          items: const [
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: "Dashboard"),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.person_2), label: "Agents"),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.chart_bar), label: "Statistics"),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings), label: "Settings"),
          ],
        ),
        tabBuilder: (context, index) {
          late final Widget content;
          late final String title;
      
          switch (index) {
            case 0:
              title = "Dashboard";
              content = DashboardPage(
                onViewStats: () => _controller.index = 2,
                onViewAgents: () => _controller.index = 1,
              );
              break;
            case 1:
              title = "Agents";
              content = const AgentsPage();
              break;
            case 2:
              title = "Statistics";
              content = const StatsPage();
              break;
            case 3:
              title = "Settings";
              content = const SettingsPage();
              break;
            default:
              title = "Page";
              content = const Center(child: Text("Page Not Found"));
          }
      
          return CupertinoTabView(
            builder: (context) {
              return CupertinoPageScaffold(
                navigationBar: CupertinoNavigationBar( border: Border(
      bottom: BorderSide(
        color: CupertinoColors.separator, // Subtle grey line
        width: 0.5, // Default iOS thickness
      ),
        ),
                  middle: index == 0
                      ? const Text("Good evening, John", style: TextStyle(fontWeight: FontWeight.w600))
                      : Text(title),
                ),
                child: content,
              );
            },
          );
        },
      ),
    );
  }
}