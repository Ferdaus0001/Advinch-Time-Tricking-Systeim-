import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class WordTimeZoneScreen extends StatefulWidget {
  const WordTimeZoneScreen({super.key});

  @override
  State<WordTimeZoneScreen> createState() => _WordTimeZoneScreenState();
}

class _WordTimeZoneScreenState extends State<WordTimeZoneScreen> {
  late Timer _timer;
  Map<String, String> timeMap = {};

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTime());
  }

  void _updateTime() {
    final now = DateTime.now().toUtc();
    setState(() {
      timeMap = {
        // Asia
        "🇧🇩 Bangladesh": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 6))), // UTC+6
        "🇮🇳 India": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 5, minutes: 30))), // UTC+5:30
        "🇯🇵 Japan": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 9))), // UTC+9
        "🇨🇳 China": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 8))), // UTC+8
        "🇸🇬 Singapore": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 8))), // UTC+8
        "🇰🇷 South Korea": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 9))), // UTC+9

        // America
        "🇺🇸 United States (New York)": DateFormat('hh:mm:ss a')
            .format(now.subtract(const Duration(hours: 4))), // UTC-4
        "🇨🇦 Canada (Toronto)": DateFormat('hh:mm:ss a')
            .format(now.subtract(const Duration(hours: 4))), // UTC-4
        "🇧🇷 Brazil": DateFormat('hh:mm:ss a')
            .format(now.subtract(const Duration(hours: 3))), // UTC-3
        "🇦🇷 Argentina": DateFormat('hh:mm:ss a')
            .format(now.subtract(const Duration(hours: 3))), // UTC-3

        // Europe
        "🇬🇧 United Kingdom": DateFormat('hh:mm:ss a').format(now), // UTC+0
        "🇫🇷 France": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 2))), // UTC+2
        "🇩🇪 Germany": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 2))), // UTC+2
        "🇷🇺 Russia (Moscow)": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3

        // Arab Countries
        "🇸🇦 Saudi Arabia": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3
        "🇦🇪 UAE (Dubai)": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 4))), // UTC+4
        "🇶🇦 Qatar": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3
        "🇰🇼 Kuwait": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3
        "🇧🇭 Bahrain": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3
        "🇴🇲 Oman": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 4))), // UTC+4
        "🇯🇴 Jordan": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3
        "🇱🇧 Lebanon": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 2))), // UTC+2
        "🇪🇬 Egypt": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 2))), // UTC+2
        "🇮🇶 Iraq": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 3))), // UTC+3
        "🇸🇾 Syria": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 2))), // UTC+2

        // Oceania
        "🇦🇺 Australia (Sydney)": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 10))), // UTC+10
        "🇳🇿 New Zealand": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 13))), // UTC+13

        // Africa
        "🇿🇦 South Africa": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 2))), // UTC+2
        "🇳🇬 Nigeria": DateFormat('hh:mm:ss a')
            .format(now.add(const Duration(hours: 1))), // UTC+1
      };
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget buildClockCard(String country, String time) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF434343), Color(0xFF000000)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black54, blurRadius: 8, offset: Offset(2, 4))
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              country,
              style: const TextStyle(color: Colors.white, fontSize: 20),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10), // spacing
          Text(
            time,
            style: const TextStyle(
                color: Colors.cyanAccent,
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back;
        }, icon: Icon(Icons.arrow_back_ios_rounded,color: Colors.white,)),
        title: const Text("🌎 World Time Zones",
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          for (var entry in timeMap.entries)
            buildClockCard(entry.key, entry.value),
        ],
      ),
    );
  }
}
