import 'dart:math';

import 'package:flutter/material.dart';
import 'Services/signaling_services.dart';
import 'modules/join_screen.dart';


void main() {
  runApp(VideoCallApp());
}

class VideoCallApp extends StatelessWidget {
  VideoCallApp({super.key});

  final String websocketUrl = "";

  final String selfCallerID =
  Random().nextInt(999999).toString().padLeft(6, '0');

  @override
  Widget build(BuildContext context) {


    SignallingService.instance.init(


      websocketUrl: websocketUrl,
      selfCallerID: selfCallerID,
    );





    return MaterialApp(
      darkTheme: ThemeData.dark().copyWith(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(),
      ),
      themeMode: ThemeMode.dark,
      home: JoinScreen(selfCallerId: selfCallerID),
    );
  }
}