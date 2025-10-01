import 'package:hive/hive.dart';

part 'todo.g.dart'; // This will be generated

@HiveType(typeId: 0)
class Todo extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String description;

  Todo({required this.id, required this.title, required this.description});
}
