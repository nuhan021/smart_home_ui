import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/resources/media_res.dart';

class CustomFanCard extends StatefulWidget {
  const CustomFanCard({
    required this.updateSpeed,
    required this.index,
    required this.pwmKey,
    required this.pwmValue,
    super.key,
  });

  final Function(String pwmKey, int value) updateSpeed;
  final int index;
  final String pwmKey;
  final int pwmValue;

  @override
  State<CustomFanCard> createState() => _CustomFanCardState();
}

class _CustomFanCardState extends State<CustomFanCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isSpinning = false;

  void toggleFan({required int value}) {
    final newVal = (value ~/ 51).round();
    print('the value: $value, the item: $newVal');
    int newDuration = 10;
    switch (newVal) {
      case 0:
        _controller.stop();
        break;
      case 1:
        newDuration = 900;
        _controller
          ..duration = Duration(milliseconds: newDuration)
          ..repeat();
        break;
      case 2:
        newDuration = 700;
        _controller
          ..duration = Duration(milliseconds: newDuration)
          ..repeat();
        break;
      case 3:
        newDuration = 400;
        _controller
          ..duration = Duration(milliseconds: newDuration)
          ..repeat();
        break;
      case 4:
        newDuration = 300;
        _controller
          ..duration = Duration(milliseconds: newDuration)
          ..repeat();
        break;
      case 5:
        newDuration = 150;
        _controller
          ..duration = Duration(milliseconds: newDuration)
          ..repeat();
        break;
    }
  }

  final List<String> _labels = [
    'Off',
    'Low',
    'Medium-Low',
    'Medium',
    'High',
    'Max',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CustomFanCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pwmValue != widget.pwmValue) {
      toggleFan(value: widget.pwmValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    toggleFan(value: widget.pwmValue);
    const cardColor = Color.fromARGB(220, 72, 130, 238);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black.withOpacity(0.1)),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            AnimatedBuilder(
              animation: _controller,
              child: SizedBox(
                width: 60, // ইমেজের সঠিক আকার
                height: 60,
                child: Image.asset(
                  MediaRes.fan,
                  fit: BoxFit.contain,
                ),
              ),
              builder: (context, child) {
                return Transform.rotate(
                  angle: _controller.value * 2 * pi,
                  alignment: Alignment.center,
                  child: child,
                );
              },
            ),

            const SizedBox(height: 10),

            Text(
              // '${_labels[widget.pwmValue ~/ 51]}',
              'Fan ${widget.index +1}',
              style: GoogleFonts.teko(
                fontSize: 21,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 6,
                activeTrackColor: cardColor.withOpacity(0.5),
                inactiveTrackColor: Colors.grey.withOpacity(0.4),
                thumbColor: cardColor,
                overlayColor: Colors.deepPurple.withOpacity(0.2),
                trackShape: const RoundedRectSliderTrackShape(),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                tickMarkShape: const RoundSliderTickMarkShape(),
                activeTickMarkColor: Colors.white,
                inactiveTickMarkColor: Colors.white70,
              ),
              child: Slider(
                value: (widget.pwmValue ~/ 51).toDouble(),
                min: 0,
                max: 5,
                divisions: 5,
                label: _labels[widget.pwmValue ~/ 51],
                onChanged: (value) {
                  HapticFeedback.mediumImpact();
                  final mappedValue = (value * 51).round();
                  widget.updateSpeed(widget.pwmKey, mappedValue);
                },
              ),
            ),

          ],
                      ),
        ),
      ),
    );
  }
}
