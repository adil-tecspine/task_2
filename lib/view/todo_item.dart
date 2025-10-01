import 'package:flutter/material.dart';
import 'package:task_2/model/todo.dart';

class TodoItem extends StatelessWidget {
  const TodoItem({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(todo.title),
        subtitle: todo.description != null ? Text(todo.description!) : null,
      ),
    );
  }
}
