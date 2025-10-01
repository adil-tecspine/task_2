import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:task_2/data/todo_repository.dart';
import 'package:task_2/model/todo.dart';

class TodoViewModel extends ChangeNotifier {
  List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  TodoViewModel() {
    loadTodos();
  }

  Future<void> loadTodos() async {
    _todos = await TodoRepository().getAllTodos();
    notifyListeners();
  }

  Future<void> addTodo(Todo todo) async {
    await TodoRepository().addTodo(todo);
    _todos.add(todo);
    notifyListeners();
  }

  Future<void> updateTodo(Todo todo) async {
    log('Old Todos: ${_todos.toString()}');
    log('Updated Todo: ${todo.toString()}');
    await TodoRepository().updateTodo(todo);
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      notifyListeners();
    }
  }

  Future<void> deleteTodo(String id) async {
    await TodoRepository().deleteTodo(id);
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}
