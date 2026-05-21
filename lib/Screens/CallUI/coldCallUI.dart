import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:deployslicksale/theme/colors.dart';

class ColdCallUI extends StatelessWidget {
  const ColdCallUI({Key? key}) : super(key: key);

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
        middle: const Text("Cold Call 6"),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            // MAIN CONTENT (Avatar, name, role, time, etc.)
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 1) Circle avatar
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: const NetworkImage(
                      "https://via.placeholder.com/150", 
                    ),
                  ),
                  const SizedBox(height: 16),
                  // 2) Name and role
                  const Text(
                    "Andrea",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Sales Director | Cloudflare",
                    style: TextStyle(
                      fontSize: 16,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // 3) Call duration/time
                  const Text(
                    "1:03",
                    style: TextStyle(
                      fontSize: 14,
                      color: CupertinoColors.systemGrey2,
                    ),
                  ),
                ],
              ),
            ),

            // USER SPOKEN TEXT BUBBLE (near bottom above the mic row)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: 90,
                  left: 16,
                  right: 16,
                ),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemGrey5,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Optional small icon next to the text
                      const Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Icon(
                          CupertinoIcons.chat_bubble_text_fill,
                          size: 20,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                      // The user’s spoken text
                      Expanded(
                        child: Text(
                          "“Thank you for asking, let's set up a time "
                          "tomorrow with your CEO to discuss further.”",
                          style: CupertinoTheme.of(context).textTheme.textStyle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // BOTTOM BAR (left icon, mic button, right icon/score)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 80,
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left Icon (e.g., call/mute/hang-up icon)
                    SizedBox(height: 65, width: 65,
                      child: CupertinoButton(
                        onPressed: () {
                          // TODO: handle phone/mute/hang-up
                        },
                        child: const Icon(
                          CupertinoIcons.phone_arrow_down_left,
                          size: 28,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                    ),

                    // Big mic button in center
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

                    // Right "Score" circle or any other small button
                    SizedBox(height: 65, width: 65,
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}