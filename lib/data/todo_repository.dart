import 'package:hive/hive.dart';
import 'package:task_2/model/todo.dart';
import 'package:task_2/utlis/app_constants.dart';
import 'package:task_2/utlis/string_resources.dart';

class TodoRepository {
  final String boxName = AppConstants.todosBox;
  late final Box<Todo> box;

  static final TodoRepository _instance = TodoRepository._internal();

  TodoRepository._internal() {
    initHive();
  }

  factory TodoRepository() {
    return _instance;
  }

  void initHive() async {
    box = Hive.box<Todo>(boxName);
  }

  // Get All Todos
  Future<List<Todo>> getAllTodos() async {
    return box.values.toList();
  }

  // Delete A Todo
  Future<void> deleteTodo(String id) async {
    final todoToDelete = box.values.firstWhere(
      (todo) => todo.id == id,
      orElse: () => throw Exception(StringResources.todoNotFoundException),
    );
    await todoToDelete.delete();
  }

  // Add A Todo
  Future<void> addTodo(Todo todo) async {
    await box.add(todo);
  }

  // Update A Todo
  Future<void> updateTodo(Todo todo) async {
    final index = box.values.toList().indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      await box.putAt(index, todo);
    } else {
      throw Exception(StringResources.todoNotFoundException);
    }
  }
}
