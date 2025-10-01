import 'package:flutter/widgets.dart';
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

  Todo({required this.title, this.description}) : id = uuid.v4();

  Todo copyWith({String? title, String? description}) {
    return Todo(
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }
}
