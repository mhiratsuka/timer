import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:ui';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        title: const Text(
          "Timer",
          style: TextStyle(color: Colors.white, letterSpacing: 1.0),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: CTimer(),
    );
  }
}

class CTimer extends StatefulWidget {
  const CTimer({super.key});

  @override
  _CTimerState createState() => _CTimerState();
}

class _CTimerState extends State<CTimer> with TickerProviderStateMixin {
  AnimationController? controller;
  int totalTime = 60;

  @override
  void initState() {
    super.initState();
    _createController();
  }

  void _createController() {
    controller?.dispose();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: totalTime),
    );
    setState(() {}); // rebuild to attach new controller
  }

  void startTimer() {
    controller?.forward(from: controller!.value);
  }

  void pauseTimer() {
    controller?.stop();
  }

  void resetTimer() {
    controller?.reset();
  }

  void increaseTime() {
    setState(() {
      totalTime += 10;
      _createController();
    });
  }

  void decreaseTime() {
    if (totalTime > 10) {
      setState(() {
        totalTime -= 10;
        _createController();
      });
    }
  }

  String get timerString {
    final remaining =
        totalTime - ((controller?.value ?? 0) * totalTime).floor();
    return remaining.toString();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller ?? AnimationController(vsync: this),
      builder: (context, child) {
        final isAnimating = controller?.isAnimating ?? false;
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 300,
                width: 300,
                child: CustomPaint(
                  foregroundPainter: MyPainter(
                    lineColor: Colors.grey,
                    completeColor: Colors.redAccent,
                    completePercent: (controller?.value ?? 0) * 100,
                    width: 20,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        backgroundColor: Colors.white70,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: isAnimating ? pauseTimer : startTimer,
                      child: Text(
                        timerString,
                        style: const TextStyle(fontSize: 60),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: resetTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Reset"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: isAnimating ? pauseTimer : startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(isAnimating ? "Pause" : "Start"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: decreaseTime,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("-10s"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: increaseTime,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("+10s"),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class MyPainter extends CustomPainter {
  final Color lineColor;
  final Color completeColor;
  final double completePercent;
  final double width;

  MyPainter({
    required this.lineColor,
    required this.completeColor,
    required this.completePercent,
    required this.width,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint line = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;

    final Paint complete = Paint()
      ..color = completeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;

    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = min(size.width / 2, size.height / 2);

    canvas.drawCircle(center, radius, line);

    final double arcAngle = 2 * pi * (completePercent / 100);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      arcAngle,
      false,
      complete,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
