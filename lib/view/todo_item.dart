import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_2/model/todo.dart';
import 'package:task_2/view/add_update_todo_screen.dart';
import 'package:task_2/view_model/todo_view_model.dart';

class TodoItem extends StatelessWidget {
  const TodoItem({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(todo.id),
      onDismissed: (direction) {
        context.read<TodoViewModel>().deleteTodo(todo.id);
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('${todo.title} Removed')));
      },
      child: Card(
        child: ListTile(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddUpdateTodoScreen(todo: todo),
            ),
          ),
          title: Text(todo.title),
          subtitle: todo.description != null ? Text(todo.description!) : null,
        ),
      ),
    );
  }
}
