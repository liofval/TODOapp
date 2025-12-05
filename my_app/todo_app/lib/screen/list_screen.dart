//メイン画面
import 'package:flutter/material.dart';
import 'package:todo_app/model/todo.dart';
import 'package:todo_app/screen/add_todo_screen.dart';
import '../widget/todo_list.dart';
import '../service/todo_service.dart';

class ListScreen extends StatefulWidget {
  final TodoService todoService;

  const ListScreen({
    super.key,
    required this.todoService,
  });

  @override
  ListScreenState createState() => ListScreenState();
}

class ListScreenState extends State<ListScreen> {
  Key _listKey = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TODOリスト')),
      body: TodoList(
          key: _listKey, // TodoList ウィジェットを配置
          todoService: widget.todoService, // ←追加
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // 画面遷移し、戻ってきたら結果（新規 Todo）を受け取る
          final updated = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTodoScreen(todoService: widget.todoService,)),
          );

          if (updated == true) {
            setState(() {
              _listKey = UniqueKey(); // 新しいキーで TodoList を再構築
            });
          }
        }, // 画面遷移については次の章で実装します
        backgroundColor:
        const Color.fromARGB(255, 160, 160, 250), // ボタン色（RGBAでも指定できます）
        foregroundColor: Colors.white,
        child: const Icon(Icons.add), // Flutter標準の「＋」アイコン
      ),
    );
  }
}