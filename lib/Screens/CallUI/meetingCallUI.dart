import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:deployslicksale/theme/colors.dart';


class MeetingCallUI extends StatelessWidget {
  const MeetingCallUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        // Leading back arrow
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).pop(),
          child: const Icon(
            CupertinoIcons.back,
            color: CupertinoColors.activeBlue,
          ),
        ),
        middle: const Text("Sales Call"),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Column(
            children: [
              // 1) The meeting image as the top element in a column.
              Container(
                height: 470, // Adjust this height based on your design needs.
                width: double.infinity,
                child: Image.network(
                  "https://via.placeholder.com/600x800",
                  fit: BoxFit.cover,
                ),
              ),
              // Spacer pushes the bottom card to the bottom of the screen.
              Expanded(child: Container()),
              // 2) Bottom "card" for name, role, time, and bottom controls.
              Container(
                width: double.infinity,
                height: 170,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 217, 197, 197),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Column( spacing: 2,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Text(
                      "Andrea",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.black,
                      ),
                    ),
                   
                    Text(
                      "Sales Director | Cloudflare",
                      style: TextStyle(
                        fontSize: 16,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                    
                    Text(
                      "1:03",
                      style: TextStyle(
                        fontSize: 14,
                        color: CupertinoColors.systemGrey2,
                      ),
                    ),
                    const Spacer(),
                    // 3) Bottom row with call control icons.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Left icon (e.g., switch camera).
                        SizedBox( width: 65, height: 65,
                          child: CupertinoButton(
                            onPressed: () {
                              // TODO: handle phone/hang-up/camera toggle
                            },
                            child: const Icon(
                              CupertinoIcons.switch_camera,
                              size: 28,
                              color: CupertinoColors.systemGrey,
                            ),
                          ),
                        ),
                        // Center mic button.
                        Container(
                          width: 65,
                          height: 65,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: CupertinoColors.activeBlue,
                          ),
                          child: CupertinoButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              // TODO: handle microphone actions
                            },
                            child: const Icon(
                              CupertinoIcons.mic_fill,
                              color: CupertinoColors.white,
                              size: 33,
                            ),
                          ),
                        ),
                        // Right button (e.g., score indicator).
                        SizedBox( width: 65, height: 65,
                          child: CupertinoButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              // TODO: handle tapping this score button
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: CupertinoColors.systemGreen,
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                "75",
                                style: TextStyle(
                                  color: CupertinoColors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}