import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:time_zione_app/time_zone_screen.dart';


class ClockScreen extends StatefulWidget {
  const ClockScreen({super.key});

  @override
  State<ClockScreen> createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen> {
  late Timer _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timeString = DateFormat('hh:mm:ss a').format(_now);
    final dateString = DateFormat('EEE, MMM d, yyyy').format(_now);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: const Text(
          "World Clock",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF141E30), Color(0xFF243B55)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.to(() => const WordTimeZoneScreen()),
            icon: const Icon(Icons.public, color: Colors.white),
          )
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF141E30), Color(0xFF243B55)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Analog Clock
            CustomPaint(
              painter: AnalogClockPainter(_now),
              size: const Size(200, 200),
            ),
            const SizedBox(height: 30),

            // Digital Clock
            Text(
              timeString,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 48,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              dateString,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnalogClockPainter extends CustomPainter {
  final DateTime dateTime;
  AnalogClockPainter(this.dateTime);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final fillBrush = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    final outlineBrush = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final centerFillBrush = Paint()..color = Colors.white;

    canvas.drawCircle(center, radius - 10, fillBrush);
    canvas.drawCircle(center, radius - 10, outlineBrush);
    canvas.drawCircle(center, 5, centerFillBrush);

    final secHandBrush = Paint()
      ..color = Colors.redAccent
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final minHandBrush = Paint()
      ..shader = const RadialGradient(colors: [Colors.cyan, Colors.blueAccent])
          .createShader(Rect.fromCircle(center: center, radius: radius))
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final hourHandBrush = Paint()
      ..shader = const RadialGradient(colors: [Colors.orange, Colors.deepOrange])
          .createShader(Rect.fromCircle(center: center, radius: radius))
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final hourX = center.dx +
        50 * cos((dateTime.hour * 30 + dateTime.minute * 0.5 - 90) * pi / 180);
    final hourY = center.dy +
        50 * sin((dateTime.hour * 30 + dateTime.minute * 0.5 - 90) * pi / 180);

    final minX = center.dx + 70 * cos((dateTime.minute * 6 - 90) * pi / 180);
    final minY = center.dy + 70 * sin((dateTime.minute * 6 - 90) * pi / 180);

    final secX = center.dx + 80 * cos((dateTime.second * 6 - 90) * pi / 180);
    final secY = center.dy + 80 * sin((dateTime.second * 6 - 90) * pi / 180);

    canvas.drawLine(center, Offset(hourX, hourY), hourHandBrush);
    canvas.drawLine(center, Offset(minX, minY), minHandBrush);
    canvas.drawLine(center, Offset(secX, secY), secHandBrush);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
