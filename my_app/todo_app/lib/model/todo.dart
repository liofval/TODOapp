//タスクの設計図
import 'package:uuid/uuid.dart';

class Todo {
  final String id;
  final String title;
  final String detail;
  final DateTime dueDate;
  final bool isCompleted;
  final String priority; // ★ 追加（"高" / "中" / "低"）

  Todo({
    String? id,
    required this.title,
    required this.detail,
    required this.dueDate,
    this.isCompleted = false,
    this.priority = '中', // ★ デフォルト値
  }) : id = id ?? const Uuid().v4();

  Todo copyWith({
    String? title,
    String? detail,
    DateTime? dueDate,
    bool? isCompleted,
    String? priority, // ★ 追加
  }) {
    return Todo(
      id: id,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority, // ★ 追加
    );
  }

  // JSONから読み込む（保存時の形式に合わせて）
  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      detail: json['detail'],
      dueDate: DateTime.parse(json['dueDate']),
      isCompleted: json['isCompleted'] ?? false,
      priority: json['priority'] ?? '中', // ★ 追加（なければ"中"）
    );
  }

  // JSONに変換（保存する形式）
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'detail': detail,
      'dueDate': dueDate.toIso8601String(),
      'isCompleted': isCompleted,
      'priority': priority, // ★ 追加
    };
  }
}


