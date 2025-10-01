import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:task_2/model/todo.dart';
import 'package:path_provider/path_provider.dart';
import 'package:task_2/utlis/app_constants.dart';
import 'package:task_2/utlis/string_resources.dart';
import 'package:task_2/view/todo_list_screen.dart';
import 'package:task_2/view_model/todo_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appDocumentDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDir.path);
  Hive.registerAdapter(TodoAdapter());
  await Hive.openBox<Todo>(AppConstants.todosBox);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TodoViewModel(),
      child: MaterialApp(
        title: StringResources.appTitle,
        theme: ThemeData(primarySwatch: Colors.blue),
        home: TodoListScreen(),
      ),
    );
  }
}
