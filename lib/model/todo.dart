import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'todo.g.dart'; // This will be generated

const uuid = Uuid();

@HiveType(typeId: 0)
class Todo extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String? description;

  Todo({required this.id, required this.title, this.description});

  factory Todo.newTodo({required String title, String? description}) =>
      Todo(id: uuid.v4(), title: title, description: description);

  Todo copyWith({String? title, String? description}) {
    return Todo(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  @override
  String toString() =>
      'Todo(id: $id, title: $title, description: $description)';
}
