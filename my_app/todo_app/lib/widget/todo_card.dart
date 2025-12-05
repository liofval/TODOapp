//個別タスク部品
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';    // 日付フォーマット用パッケージ
import '../model/todo.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;                // 表示する Todo データ
  final VoidCallback? onToggle;   // 完了トグル用コールバック（任意）
  const TodoCard({super.key, required this.todo, this.onToggle,});

  @override
  Widget build(BuildContext context) {
    // 優先度に応じた色を設定
    Color priorityColor;
    switch (todo.priority) {
      case '高':
        priorityColor = Colors.red;
        break;
      case '中':
        priorityColor = Colors.orange;
        break;
      case '低':
      default:
        priorityColor = Colors.green;
        break;
    }

    return Card(
      color: Color.fromARGB(255, 130, 167, 236),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: SizedBox(
        width: double.infinity,
        height: 150,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── 左端：チェックアイコン（タップでトグル）
            IconButton(
              iconSize: 32,
              icon: Icon(
                todo.isCompleted
                    ? Icons.check_circle   // チェック済み
                    : Icons.radio_button_unchecked, // 未チェック
                color: Colors.white,
              ),
              onPressed: onToggle,
            ),
            const SizedBox(width: 8),
            // ── テキスト群
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    todo.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    todo.detail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    DateFormat('M月d日(E)').format(todo.dueDate),
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}