import 'package:flutter/material.dart';

enum AgentType {
  fullSalesMeeting,
  fullSalesCycle,
  frameContract,
  frameDisarm,
  frameLinear,
  focusQualify,
  focusObjection,
  focusValue,
  focusClosing,
  
 
}
class AgentCardModel {
    

  final String imageAsset;
  final String title;
  final String subtitle;
  final void Function(BuildContext) onTap;

  AgentCardModel({
   
    required this.imageAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}

