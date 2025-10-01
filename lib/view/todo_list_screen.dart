import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_2/view/add_todo_screen.dart';
import 'package:task_2/view/todo_item.dart';
import 'package:task_2/view_model/todo_view_model.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo List')),
      body: Consumer<TodoViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.todos.isEmpty) {
            return const Center(child: Text('No todos available.'));
          }
          return ListView.builder(
            itemCount: viewModel.todos.length,
            itemBuilder: (context, index) {
              final todo = viewModel.todos[index];
              return TodoItem(todo: todo);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddUpdateTodoScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
