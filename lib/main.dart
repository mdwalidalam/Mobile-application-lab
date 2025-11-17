import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import 'home_fragment.dart';
import 'setting_fragment.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _index = 0;

  final screens = [
    const HomeFragment(),
    const SettingsFragment(),
  ];

  // Request camera permission
  Future<void> requestCameraPermission() async {
    var status = await Permission.camera.request();
    if (status.isGranted) {
      openCameraIntent();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Camera permission denied")),
      );
    }
  }

  // Open camera using Android Intent
  Future<void> openCameraIntent() async {
    final Uri cameraUri = Uri(scheme: 'content', path: '');

    // Using built-in intent
    const cameraIntent = "android.media.action.IMAGE_CAPTURE";

    try {
      await launchUrl(
        Uri.parse("intent:$cameraIntent#Intent;end"),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Intents, Permissions, Fragments")),
        body: screens[_index],
        floatingActionButton: FloatingActionButton(
          onPressed: requestCameraPermission,
          child: const Icon(Icons.camera_alt),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: (value) {
            setState(() {
              _index = value;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            )
          ],
        ),
      ),
    );
  }
}