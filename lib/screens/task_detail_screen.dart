import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskDetailScreen extends StatelessWidget {
  final Task task;

  const TaskDetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(task.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Description: ${task.description}'),
            Text('Category: ${task.category}'),
            Text('Priority: ${task.priority}'),
            Text('Due Date: ${task.dueDate.toString()}'),
            Text('Completed: ${task.isCompleted ? 'Yes' : 'No'}'),
          ],
        ),
      ),
    );
  }
}
