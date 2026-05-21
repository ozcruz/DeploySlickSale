import 'dart:math';

import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
/// A button that requires a press-and-hold to confirm.
/// While holding, it pulses and fills the background circle based on hold progress.
/// On completion, it shows a checkmark and calls [onComplete].

















class HoldToConfirmButton extends StatefulWidget {
  final VoidCallback onComplete;
  final Duration holdDuration;

  const HoldToConfirmButton({
    Key? key,
    required this.onComplete,
    this.holdDuration = const Duration(seconds: 2),
  }) : super(key: key);

  @override
  _HoldToConfirmButtonState createState() => _HoldToConfirmButtonState();
}

class _HoldToConfirmButtonState extends State<HoldToConfirmButton>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _pulseController;
  late AnimationController _checkController;
  bool _isHolding = false;
  bool _completed = false;

  @override
  void initState() {
    super.initState();

    // 1) Controller for the hold progress
    _progressController = AnimationController(
      vsync: this,
      duration: widget.holdDuration,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() => _completed = true);
          HapticFeedback.lightImpact();
          _pulseController.stop();
          _checkController.forward();
          Future.delayed(const Duration(milliseconds: 500), widget.onComplete);
        }
      });

    // 2) Pulse animation while holding
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
      lowerBound: 0.95,
      upperBound: 1.05,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _pulseController.reverse();
        } else if (status == AnimationStatus.dismissed) {
          _pulseController.forward();
        }
      });

    // 3) Checkmark scale-up animation on completion
    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
  }

  void _onHoldStart() {
    setState(() {
      _isHolding = true;
      _completed = false;
      _checkController.value = 0.0;
    });
    HapticFeedback.selectionClick();
    _pulseController.forward();
    _progressController.forward();
  }

  void _onHoldEnd() {
    if (!_completed) {
      setState(() => _isHolding = false);
      _progressController.reverse();
      _pulseController.stop();
      _pulseController.value = 1.0; // reset scale
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _pulseController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double size = 80.0;
    return GestureDetector(
      onLongPressStart: (_) => _onHoldStart(),
      onLongPressEnd: (_) => _onHoldEnd(),
      onLongPressCancel: _onHoldEnd,
      child: ScaleTransition(
        scale: _pulseController,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 1️⃣ Base circle with subtle shadow
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
            // 2️⃣ Filling background according to progress
            if (!_completed)
              AnimatedBuilder(
                animation: _progressController,
                builder: (_, __) => Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    color: AppColors.testbrandStart
                        .withOpacity(_progressController.value),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            // 3️⃣ Solid green background when completed
            if (_completed)
              Container(
                width: size,
                height: size,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            // 4️⃣ Checkmark or multi-line label
            if (_completed)
              ScaleTransition(
                scale: _checkController,
                child:
                    const Icon(Icons.check, size: 32, color: Colors.white),
              )
            else
              SizedBox(
                width: size * 0.7,
                child: Text(
                  'Hold\nto begin',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color:
                        _isHolding ? Colors.white : Colors.black54,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

 //  DecoratedBox(
  //          decoration: BoxDecoration(
  //  border: Border.all(color: AppColors.ggGradeEnd, width: 1),
  //  borderRadius: BorderRadius.circular(8),
  //),
    //      child: CupertinoButton( color: Colors.transparent, sizeStyle: CupertinoButtonSize.medium,
      //      onPressed: _nextStep, // Move to next step
        //    child: const Text("Set up your profile",
          //      style: TextStyle(color: AppColors.ggGradeEnd)),
         // ),
        //),


void showSignOutActionSheet(BuildContext context) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext popupContext) => CupertinoActionSheet(
      title: const Text('Sign Out'),
      message: const Text('Are you sure you want to sign out?'),
      actions: [
        CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () {
            // First dismiss the sheet:
            Navigator.of(popupContext).pop();
            // Then do your real sign-out logic:
            // AuthService.signOut();
          },
          child: const Text('Sign Out'),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () {
          // Only dismiss the sheet:
          Navigator.of(popupContext).pop();
        },
        child: const Text('Cancel'),
      ),
    ),
  );
}