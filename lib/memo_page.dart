import 'package:flutter/material.dart';

/// メモ帳アプリのメインページ
class MemoPage extends StatefulWidget {
  const MemoPage({super.key});

  @override
  State<MemoPage> createState() => _MemoPageState();
}

class _MemoPageState extends State<MemoPage> {
  /// テキスト入力コントローラー
  final TextEditingController _textEditingController = TextEditingController();

  /// メモリスト
  /// finalとして宣言する方が堅牢です。これにより、誤ってリストのインスタンス自体が置き換えられるのを防ぎます。
  final List<String> _memoList = [];

  @override
  void dispose() {
    // 親クラスのリソース解放は、子クラスのリソースが解放された後に行うべき
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Memo Page")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            TextFormField(
              controller: _textEditingController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'input here',
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _memoList.length,
                itemBuilder: (BuildContext context, int index) {
                  final item = _memoList[index];
                  final dispIndex = index + 1;
                  return Card(
                    child: InkWell(
                      onTap: () => null,
                      child: ListTile(
                        title: Text("$dispIndex : $item"),
                        contentPadding: const EdgeInsets.all(8),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          FloatingActionButton(
            onPressed: () => _onPressedAddItemButton(),
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            onPressed: () => null,
            child: const Icon(Icons.delete),
          ),
        ],
      ),
    );
  }

  /// カードアイテムをタップした時の処理
  /// 削除するかどうかを確認するダイアログを表示し、削除する場合はメモリストから削除します。
  ///
  /// [index] 削除するアイテムのインデックス
  ///
  /// [Future<void>]を返します。
  ///
  /// 利用例:
  /// ```dart
  /// Card(
  ///   child: InkWell(
  ///     onTap: () => _onTapCardItem(index),
  ///     child: ListTile(
  ///       title: Text("Hello, World!"),
  ///       contentPadding: const EdgeInsets.all(8),
  ///     ),
  ///   ),
  /// );
  /// ```
  Future<void> _onTapCardItem(int index) async {
    final dispIndex = index + 1;
    final result = await _showAlertDialog("削除しますか？", "$dispIndex番目のメモを削除します。");
    if (result == true) {
      setState(() {
        _memoList.removeAt(index);
      });
      _showSnackBar("$dispIndex番目のメモを削除しました。");
    } else {
      _showSnackBar("処理をキャンセルしました。");
    }
  }

  /// アイテムを追加するボタンを押した時の処理
  ///
  /// 入力フィールドに文字が入力されていない場合は、メッセージを表示します。
  ///
  /// 入力フィールドに文字が入力されている場合は、メモリストに追加します。
  ///
  /// [void]を返します。
  ///
  /// 利用例:
  /// ```dart
  /// FloatingActionButton(
  ///   onPressed: () => _onPressedAddItemButton(),
  ///   child: const Icon(Icons.add),
  /// );
  /// ```
  void _onPressedAddItemButton() {
    final newMemo = _textEditingController.text;
    if (newMemo.isEmpty) {
      _showSnackBar("文字を入力してください。");
      return;
    }
    setState(() {
      _memoList.add(newMemo);
    });
    _textEditingController.clear(); // 入力フィールドをクリア
  }

  /// アイテムを削除するボタンを押した時の処理
  ///
  /// すべてのアイテムを削除するかどうかを確認するダイアログを表示し、削除する場合はメモリストをクリアします。
  ///
  /// [Future<void>]を返します。
  ///
  /// 利用例:
  /// ```dart
  /// FloatingActionButton(
  ///   onPressed: () => _onPressedDeleteItemsButton(),
  ///   child: const Icon(Icons.delete),
  /// );
  /// ```
  Future<void> _onPressedDeleteItemsButton() async {
    final result = await _showAlertDialog("削除しますか？", "すべてのアイテムを削除します。");
    if (result == true) {
      setState(() {
        _memoList.clear();
      });
      _showSnackBar("すべてのメモを削除しました。");
    } else {
      _showSnackBar("処理をキャンセルしました。");
    }
  }

  /// スナックバーを表示する
  ///
  /// [message] 表示するメッセージ
  ///
  /// [void]を返します。
  ///
  /// 利用例:
  /// ```dart
  /// _showSnackBar("Hello, World!");
  /// ```
  void _showSnackBar(String message) {
    final snackBar = SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// アラートダイアログを表示する
  ///
  /// [title] 表示するタイトル
  ///
  /// [message] 表示するメッセージ
  ///
  /// [Future<bool?>]を返します。
  ///
  /// 利用例:
  /// ```dart
  /// final result = await _showAlertDialog("削除しますか？", "すべてのアイテムを削除します。");
  /// ```
  Future<bool?> _showAlertDialog(String title, String message) async {
    return await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop(false); // Noが押された
              },
            ),
            TextButton(
              child: const Text('Yes'),
              onPressed: () {
                Navigator.of(context).pop(true); // Yesが押された
              },
            ),
          ],
        );
      },
    );
  }
}
