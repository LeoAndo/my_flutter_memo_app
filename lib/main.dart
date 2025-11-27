import 'package:flutter/material.dart';
import 'package:my_flutter_memo_app/memo_page.dart';
import 'package:my_flutter_memo_app/theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // main.dartのbodyをMemoPageに変更するとメモ画面が表示される。
    return MaterialApp(
      theme: ThemeData(colorScheme: MaterialTheme.lightScheme()),
      darkTheme: ThemeData(colorScheme: MaterialTheme.darkScheme()),
      home: Scaffold(body: MemoPage()),
    );
  }
}
