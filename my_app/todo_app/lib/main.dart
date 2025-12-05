//アプリの開始地点
import 'package:flutter/material.dart';
//import 'widget/todo_card.dart';   // 追加: TodoCard をインポート
//import 'model/todo.dart';        // Todo モデルをインポート
//import 'package:intl/date_symbol_data_local.dart'; // 日本語などロケール情報を読み込む
import 'screen/list_screen.dart';
import 'service/todo_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ほかの import は省略

void main() async {
  // Flutter のプラグイン初期化。非同期処理を行う場合は必須
  WidgetsFlutterBinding.ensureInitialized();

  // ① SharedPreferences を初期化（端末に小さなキー／バリューで保存できる）
  //→スマホの中にデータを保存する（例えばやることリストを保存するなど）
  final prefs = await SharedPreferences.getInstance();
  //final:不変変数　プログラム実行時に一度だけ値を設定（現在時刻など）
  //同じく不変変数　const：プログラム実行時に値がすでに決まっている（円周率など）

  // ② SharedPreferences を使って TodoService を生成（保存・読み込みの窓口）
  final todoService = TodoService(prefs);

  // ③ TodoService をアプリ全体へ渡す
  //flutterアプリを起動　画面を作るMyAppウィジェットにサービスを渡している
  runApp(MyApp(todoService: todoService));
}

//見た目が変わらない固定の画面の土台
class MyApp extends StatelessWidget {
  //アプリの中で todoService（保存や読み込みのための道具）を使えるように
  const MyApp({super.key, required this.todoService});

  // アプリ全体で共有する TodoService
  final TodoService todoService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //MateriaAppの中身

      title: 'Todo App',

      //アプリ全体の色やボタンのスタイルを決める
      theme: ThemeData(
        //背景色
        scaffoldBackgroundColor: Color.fromARGB(255, 171, 213, 255),
      ),
      home: ListScreen(todoService: todoService),
      //最初に表示する画面：ListScreen
      // ListScreen にtodoServiceを引数としてわたす
    );
  }
}
