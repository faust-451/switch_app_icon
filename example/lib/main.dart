import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:switch_app_icon/switch_app_icon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
        body: Center(
          child: Column(
            children: [
              TextButton(
                onPressed: () {
                  SwitchAppIcon.setupAppIcon(iconName: "default", iconList: ["icon_1", "default"]);
                },
                child: const Text('Icon default'),
              ),
              TextButton(
                onPressed: () {
                  SwitchAppIcon.setupAppIcon(iconName: "icon_1", iconList: ["icon_1", "default"]);
                },
                child: const Text('Icon alternative'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
