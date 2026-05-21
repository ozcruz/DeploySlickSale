import 'package:deployslicksale/Models/agentCardModel.dart';
import 'package:deployslicksale/Screens/CallUI/coldCallUI.dart';
import 'package:deployslicksale/Screens/CallUI/meetingCallUI.dart';
import 'package:deployslicksale/Widgets/agentCards.dart';

import 'package:flutter/cupertino.dart';

final Map<AgentType, AgentCardModel> agentCardDataMap = {
  AgentType.fullSalesMeeting: AgentCardModel(
    imageAsset: 'handshake.jpg',
    title: 'Sales Meeting',
    subtitle: 'Customize your prospect & close any deal in your industry',
    onTap: (ctx) => Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const MeetingCallUI()),
    ),
  ),
   AgentType.fullSalesCycle: AgentCardModel(
    imageAsset: 'handshake.jpg',
    title: 'Full Sales Cycle',
    subtitle: 'Go through the entire sales cycle & close any deal in your industry',
    onTap: (ctx) => Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const MeetingCallUI()),
    ),
  ),
  AgentType.frameContract: AgentCardModel(
    imageAsset: 'contractpic.jpg',
    title: 'Contract Framework Agent',
    subtitle: 'Be your prospects trusted advisor & see how outcomes change',
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const MeetingCallUI()),
  );},
  ),
  AgentType.frameDisarm: AgentCardModel(
    imageAsset: 'disarmpic.jpg',
    title: 'Disarming Agent',
    subtitle: 'Master low pressure selling & neutral language to close more',
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const MeetingCallUI()),
  );},
  ),
  AgentType.frameLinear: AgentCardModel(
    imageAsset: 'linearAgent.png',
    title: 'Trajectory Agent',
    subtitle: "Guide the prospect's level of interest through a linear process",
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const MeetingCallUI()),
  );},
  ),
 AgentType.focusQualify: AgentCardModel(
    imageAsset: 'qualify.png',
    title: 'Qualify Agent',
    subtitle: 'Uncover the real challenges & motives',
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const ColdCallUI()),
    );},
  ),
  AgentType.focusValue: AgentCardModel(
    imageAsset: 'value.png',
    title: 'Value Agent',
    subtitle: 'Inspire buy-in by igniting the right emotions',
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const ColdCallUI()),
    );},
  ),
  AgentType.focusObjection: AgentCardModel(
    imageAsset: 'objections.png',
    title: 'Objection Agent',
    subtitle: 'Turn excuses into win-win situations',
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const ColdCallUI()),
    );},
  ),
  AgentType.focusClosing: AgentCardModel(
    imageAsset: 'closing.png',
    title: 'Closing Agent',
    subtitle: 'Steer negotiations to a yes',
    onTap: (ctx) {Navigator.of(ctx, rootNavigator: true).push(
      CupertinoPageRoute(builder: (_) => const ColdCallUI()),
    );},
  ),
};

Widget buildAgentCard(
  BuildContext context,
  AgentType type, {
  double width = 280,
}) {
  final data = agentCardDataMap[type]!;
  return buildPracticeCard(
    context,
    width,
    data.imageAsset,
    data.title,
    data.subtitle,
    () => data.onTap(context),
  );
}

Widget buildFocusAgent(
  BuildContext context,
  AgentType type, {
  double width = 280,
}) {
  final data = agentCardDataMap[type]!;
  return buildFocusCard(
    context,
    width,
    data.imageAsset,
    data.title,
    data.subtitle,
    () => data.onTap(context),
  );
}