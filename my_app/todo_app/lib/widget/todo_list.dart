/*
タスクリスト部品
① スマホ内からタスクを読み込む
② _todos に入れて表示
③ 新しいタスクを追加できる
④ チェックしたら削除できる
⑤ 見た目は TodoCard に任せる
 */

import 'package:flutter/material.dart';
//import 'package:intl/date_symbol_data_local.dart'; // 日本語などロケール情報を読み込む
import '../service/todo_service.dart'; // ←追加
import '../model/todo.dart'; // 作成したTodoクラス
import '../widget/todo_card.dart'; // 作成したTodoCardウィジェット

//スマホ内にデータを保存したり読み込んだりするtodoStateを使用可能に
class TodoList extends StatefulWidget {
  const TodoList({super.key, required this.todoService}); // ←追加
  final TodoService todoService; // ←追加

  @override
  State<TodoList> createState() => TodoListState();
}

class TodoListState extends State<TodoList> {
  //List<Todo>：今表示するタスクの一覧を記憶するリスト
  final List<Todo> _todos = [];
  //_isLoadingまだ読み込み中かどうかを覚えておくフラグ
  bool _isLoading = true; // ←追加

  /*
  // テスト用のTodoデータ（あとで追加画面から動的に増える想定）
  final List<Todo> todos = [
    Todo(
      title: '大学のレポート',
      detail: '心理学のレポートを2000字で書く',
      dueDate: DateTime(2025, 1, 15),
      isCompleted: false,
    ),
    Todo(
      title: '買い物',
      detail: '牛乳、パン、卵を買う',
      dueDate: DateTime(2025, 1, 10),
      isCompleted: true,
    ),
    Todo(
      title: 'アルバイト',
      detail: '金曜日のシフト、17時から21時',
      dueDate: DateTime(2025, 1, 12),
      isCompleted: false,
    ),
    Todo(
      title: '友達との約束',
      detail: '土曜日に映画を見に行く',
      dueDate: DateTime(2025, 1, 20),
      isCompleted: false,
    ),
    Todo(
      title: '図書館',
      detail: '借りた本を返却する（期限：来週火曜日）',
      dueDate: DateTime(2025, 1, 9),
      isCompleted: true,
    ),
  ];
  */

  // データ読み込み処理関数を追加
  //todoService.getTodos() を使って、保存しておいたタスクを全部読み込み
  //読み込んだら _todos に入れて、「読み込み終わったよ！」と _isLoading を false にする
  Future<void> _loadTodos() async {
    final todos = await widget.todoService.getTodos();
    setState(() {
      _todos.addAll(todos);
      _isLoading = false;
    });
  }

  // 追加画面から呼ばれる追加関数を追加
  //新しいタスクを追加して保存
  void addTodo(Todo newTodo) async {
    setState(() => _todos.add(newTodo));
    await widget.todoService.saveTodos(_todos);
  }

  // チェックボタンから呼ばれる削除関数を追加
  //指定のタスクを削除して保存
  Future<void> _deleteTodo(Todo todo) async {
    setState(() => _todos.removeWhere((t) => t.id == todo.id));
    await widget.todoService.saveTodos(_todos);
  }

  //画面が最初に表示されるときに _loadTodos() を呼んで、スマホ内に保存されているタスクを読み込む
  @override
  void initState() {
    super.initState();
    _loadTodos(); // ←追加 SharedPreferences から読み込み
  }

  @override
  /*
  タスク一覧を表示する
  ・if(読み込み中)ローディングマークを表示
  ・(読み終わったら)タスクの数だけカードを並べる
  ・各タスクはTodoCardという別ファイルのウィジェットで表示
   */
  Widget build(BuildContext context) {
    if (_isLoading) { // 読込中はローディングインジケーターを表示
      return const Center(child: CircularProgressIndicator());
    }
    return ListView.builder(
      itemCount: _todos.length,
      itemBuilder: (context, index) {
        final todo = _todos[index]; // ←追加
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: TodoCard(todo: todo, onToggle:() => _deleteTodo(todo),),
          //child: TodoCard(todo: todos[index]),
        );
      },
    );
  }
}