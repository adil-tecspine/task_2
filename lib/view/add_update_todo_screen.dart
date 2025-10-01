import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_2/model/todo.dart';
import 'package:task_2/utlis/dimen.dart';
import 'package:task_2/utlis/string_resources.dart';
import 'package:task_2/view_model/todo_view_model.dart';

class AddUpdateTodoScreen extends StatefulWidget {
  const AddUpdateTodoScreen({super.key, this.todo});

  final Todo? todo;

  @override
  State<AddUpdateTodoScreen> createState() => _AddUpdateTodoScreenState();
}

class _AddUpdateTodoScreenState extends State<AddUpdateTodoScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late final bool isUpdate;

  @override
  void initState() {
    super.initState();
    isUpdate = widget.todo != null;
    if (isUpdate) {
      _titleController.text = widget.todo!.title;
      _descriptionController.text = widget.todo!.description ?? '';
    }
  }

  void onSubmit() {
    if (_formKey.currentState!.validate()) {
      if (isUpdate) {
        context.read<TodoViewModel>().updateTodo(
          widget.todo!.copyWith(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim().isNotEmpty
                ? _descriptionController.text.trim()
                : null,
          ),
        );
        Navigator.pop(context);
        return;
      }
      context.read<TodoViewModel>().addTodo(
        Todo.newTodo(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim().isNotEmpty
              ? _descriptionController.text.trim()
              : null,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isUpdate
              ? StringResources.updateTodoAppbarTitle
              : StringResources.addTodoAppbarTitle,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(Dimen.padding16),
        child: Form(
          key: _formKey,
          child: Column(
            spacing: Dimen.padding20,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: StringResources.todoTitleHint,
                  border: OutlineInputBorder(),
                ),
                autofocus: true,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  value = value?.trim();
                  if (value == null || value.isEmpty) {
                    return StringResources
                        .requiredError; // Error message if empty
                  }
                  return null; // No error
                },
              ),
              Expanded(
                child: TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: StringResources.todoDescriptionHint,
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 150,
                  minLines: 150,
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onSubmit,
                  child: Text(
                    isUpdate
                        ? StringResources.updateTodoAppbarTitle
                        : StringResources.addTodoAppbarTitle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
