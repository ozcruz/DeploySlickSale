import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:deployslicksale/Screens/TabPages/navigator.dart';

class ChatOnboardingPage extends StatefulWidget {
  const ChatOnboardingPage({Key? key}) : super(key: key);

  @override
  _ChatOnboardingPageState createState() => _ChatOnboardingPageState();
}

class _ChatOnboardingPageState extends State<ChatOnboardingPage> {
  final List<Map<String, dynamic>> _steps = [
    {'icon': Icons.business, 'question': "What's your industry?", 'answer': ''},
    {'icon': Icons.work, 'question': "What's your role?", 'answer': ''},
    {'icon': Icons.chat, 'question': "Pitch your product in one sentence.", 'answer': ''},
    {'icon': Icons.account_circle, 'question': "Choose your coach avatar:", 'answer': ''},
  ];
  int _current = 0;
  final TextEditingController _ctrl = TextEditingController();
  List<Widget> _chat = [];

  void _sendAnswer() {
    final ans = _ctrl.text.trim();
    if (ans.isEmpty) return;
    setState(() {
      _chat.add(_buildBubble(ans, right: true));
      _steps[_current]['answer'] = ans;
      _ctrl.clear();
      _current++;
      if (_current < _steps.length) {
        _chat.add(_buildBubble(_steps[_current]['question'], right: false));
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const TabPages()),
        );
      }
    });
  }

  Widget _buildBubble(String text, {bool right = false}) {
    return Align(
      alignment: right ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: right ? AppColors.testbrandStart : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text, style: TextStyle(color: right ? Colors.white : Colors.black)),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _chat.add(_buildBubble(_steps[0]['question'], right: false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Start'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const TabPages()),
            ),
            child: Text('Skip', style: TextStyle(color: AppColors.testbrandStart)),
          )
        ],
      ),
      body: Column(
        children: [
          // Progress dots
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _steps.length,
                (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _current ? 12 : 8,
                  height: i == _current ? 12 : 8,
                  decoration: BoxDecoration(
                    color: i <= _current ? AppColors.testbrandStart : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          // Chat history
          Expanded(
            child: ListView(padding: const EdgeInsets.all(12), children: _chat),
          ),
          // Input field
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(children: [
                Expanded(
                  child: CupertinoTextField(
                    controller: _ctrl,
                    placeholder: 'Your answer...',
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CupertinoButton(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  color: AppColors.testbrandStart,
                  onPressed: _sendAnswer,
                  child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}