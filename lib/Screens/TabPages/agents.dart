import 'package:deployslicksale/Models/Data/agentCardData.dart';
import 'package:deployslicksale/Models/agentCardModel.dart';
import 'package:deployslicksale/Screens/CallUI/coldCallUI.dart';
import 'package:deployslicksale/Widgets/agentCards.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../CallUI/meetingCallUI.dart';

class AgentsPage extends StatelessWidget {
  const AgentsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
   
Map <String, List<AgentType>> agents = {
  "Focus": [AgentType.focusQualify, AgentType.focusValue, AgentType.focusObjection, AgentType.focusClosing],
  "Frame": [AgentType.frameContract, AgentType.frameDisarm, AgentType.frameLinear],
  "Full": [AgentType.fullSalesMeeting, AgentType.fullSalesCycle],
};
    return CupertinoPageScaffold(
 
       backgroundColor: AppColors.currentBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1) ** Full Sales Meeting Section Title
              const SizedBox(height: 20),
              _sectionHeader(context, "Full Sales Meeting"),
                const SizedBox(height: 8),
 SizedBox(
  height: 230, //225 + 5. keep it like that and find a way to get the height into tthis value
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    itemCount: agents['Full']?.length ?? 0,
    itemBuilder: (context, index) {
      final agentType = agents['Full']![index];
      return buildAgentCard(context, agentType, width: 205);
    },
    separatorBuilder: (context, index) => const SizedBox(width: 16),
  ),
),
  const SizedBox(height: 24),

              // ** FEEDBACK ILLUSTRATION
             
 Center(
   child: Container( 
                          width: 343,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration( boxShadow:  [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 4,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
                            borderRadius: BorderRadius.circular(8),
                            color: const Color.fromARGB(255, 255, 255, 255)
                          ),
                          child: Row( //some kind of credit counter will go here
                            children: [Image.asset("assets/salesillustration1.jpg", width: 40, height: 40,),
                              Column( crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text( 
                                    "You're doing great!",
                                    style: TextStyle( decoration: TextDecoration.none, fontWeight: FontWeight.w600,
                                      color: AppColors.primaryAction,
                                      fontSize: 14, 
                                    ),
                                  ),
                                  Text( 
                                    "Focus on qualifying to level up quick",
                                    style: TextStyle( decoration: TextDecoration.none, fontWeight: FontWeight.normal,
                                      color: AppColors.greyText,
                                      fontSize: 14, 
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
 ),
              // 3) Focus Section
              const SizedBox(height: 24),
              _sectionHeader(context, "Focus"),
              const SizedBox(height: 6),
          SizedBox(
  height: 230,
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    itemCount: agents['Focus']?.length ?? 0,
    itemBuilder: (context, index) {
      final agentType = agents['Focus']![index];
      return buildAgentCard(context, agentType, width: 235);
    },
    separatorBuilder: (context, index) => const SizedBox(width: 16),
  ),
),

              // 4) Advanced Frameworks Section
              const SizedBox(height: 24),
              _sectionHeader(context, "Advanced Frameworks"),
              const SizedBox(height: 6),
   
SizedBox(
  height: 230,
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    itemCount: agents['Frame']?.length ?? 0,
    itemBuilder: (context, index) {
      final agentType = agents['Frame']![index];
      return buildAgentCard(context, agentType);
    },
    separatorBuilder: (context, index) => const SizedBox(width: 16),
  ),
),
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable section header text style.
  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  /// Small pill-like tag (e.g., "call", "Persona", "Product")
  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: CupertinoColors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: CupertinoColors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

}
