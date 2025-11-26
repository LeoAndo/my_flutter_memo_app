import 'package:flutter/material.dart';
import 'package:my_flutter_memo_app/memo_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // main.dartのbodyをMemoPageに変更するとメモ画面が表示される。
    return const MaterialApp(home: Scaffold(body: MemoPage()));
  }
}
