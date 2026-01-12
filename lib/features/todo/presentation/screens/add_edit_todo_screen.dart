import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/todo_bloc.dart';
import '../../bloc/todo_event.dart';
import '../../data/models/todo_model.dart';

class AddEditTodoScreen extends StatefulWidget {
  final Todo? todo;

  const AddEditTodoScreen({super.key, this.todo});

  @override
  State<AddEditTodoScreen> createState() => _AddEditTodoScreenState();
}

class _AddEditTodoScreenState extends State<AddEditTodoScreen> {
  late TextEditingController _controller;
  bool completed = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.todo?.todo ?? '');
    completed = widget.todo?.completed ?? false;
  }

  void _saveTask() {
    if (_controller.text.trim().isEmpty) return;

    if (widget.todo == null) {
      // ➕ ADD
      context.read<TodoBloc>().add(AddTodo(_controller.text.trim()));
    } else {
      // ✏️ UPDATE
      context.read<TodoBloc>().add(
        UpdateTodo(
          Todo(
            id: widget.todo!.id,
            todo: _controller.text.trim(),
            completed: completed,
          ),
        ),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.todo != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Task' : 'Add Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Task title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (isEdit)
              CheckboxListTile(
                checkColor: Colors.white,
                activeColor: Colors.blue,
                value: completed,
                onChanged: (v) => setState(() => completed = v!),
                title: const Text('Completed'),
              ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // 👈 background color
                  foregroundColor: Colors.white, // 👈 text/icon color
                ),
                child: Text(isEdit ? 'Update Task' : 'Add Task'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
