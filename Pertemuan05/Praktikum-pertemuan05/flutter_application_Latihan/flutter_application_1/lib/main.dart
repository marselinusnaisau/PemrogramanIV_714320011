import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/cutom_font.dart';
import 'package:flutter_application_1/components/dynamic_scrolling_screen.dart';
import 'package:flutter_application_1/components/first_screen.dart';
import 'package:flutter_application_1/components/image.dart';
import 'package:flutter_application_1/components/image_asset.dart';
import 'package:flutter_application_1/components/scrolling_screen.dart';
import 'package:flutter_application_1/components/scrolling_screen_list_builder.dart';
import 'package:flutter_application_1/components/scrolling_screen_list_view_separated.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      debugShowCheckedModeBanner: false,
      home: const FirstScreen(), // tambahkan const
    );
  }
}
