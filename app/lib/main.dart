// lib/main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_options.dart';
import 'screens/dashboard_screen.dart'; // <- écran du dashboard

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RoomSense Monitor',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: const DashboardWrapper(),
    );
  }
}

/// Wrapper for real-time Firebase updates
class DashboardWrapper extends StatefulWidget {
  const DashboardWrapper({super.key});

  @override
  State<DashboardWrapper> createState() => _DashboardWrapperState();
}

class _DashboardWrapperState extends State<DashboardWrapper> {
  final DatabaseReference classroomRef =
  FirebaseDatabase.instance.ref("classroom");

  Map<String, dynamic> roomData = {
    "temperature": 0.0,
    "humidity": 0.0,
    "people_count": 0,
    "room_state": "Unknown",
  };

  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();

    // Listen to Firebase changes in real-time
    classroomRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data != null) {
        setState(() {
          roomData = {
            "temperature": data["temperature"] ?? 0.0,
            "humidity": data["humidity"] ?? 0.0,
            "people_count": data["people"] ?? 0,
            "room_state": data["room_state"] ?? "Unknown",
          };
          isLoading = false;
        });
      }
    }, onError: (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (error != null) {
      return Scaffold(
        body: Center(child: Text("Erreur: $error")),
      );
    }

    return DashboardScreen(roomData: roomData);
  }
}
