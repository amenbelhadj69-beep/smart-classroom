// lib/dashboard_screen.dart
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final Map<String, dynamic> roomData;

  const DashboardScreen({super.key, required this.roomData});

  @override
  Widget build(BuildContext context) {
    // Define your medieval theme colors
    const royalRed = Color(0xFF8B0000);
    const creamWhite = Color(0xFFFFFDD0);

    return Scaffold(
      backgroundColor: creamWhite,
      appBar: AppBar(
        backgroundColor: royalRed,
        title: const Text(
          "RoomSense Dashboard",
          style: TextStyle(
            fontFamily: 'Georgia', // Medieval/royal feel
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          color: creamWhite,
          elevation: 6,
          margin: const EdgeInsets.all(24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: royalRed, width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Température: ${roomData['temperature']} °C",
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: royalRed,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Humidité: ${roomData['humidity']} %",
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: royalRed,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Personnes: ${roomData['people_count']}",
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: royalRed,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "État de la salle: ${roomData['room_state']}",
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: roomData['room_state'].toString().contains("Not")
                        ? Colors.black
                        : Colors.green[800],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
