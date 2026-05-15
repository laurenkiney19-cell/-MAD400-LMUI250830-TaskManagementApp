import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    this.onDelete,
  });

  Color _getPriorityColor() {
    switch (task.priority) {
      case 'High':
        return Colors.red; // [cite: 123]
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isOverdue = task.dueDate.isBefore(DateTime.now()) && !task.isCompleted;

    return Card(
      color: isOverdue ? Colors.red.shade50 : null, // [cite: 125]
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: _getPriorityColor(),
          child: Icon(
            _getCategoryIcon(task.category),
            color: Colors.white,
            size: 20,
          ), // [cite: 124]
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : null, // [cite: 59]
            fontWeight: FontWeight.bold,
            color: isOverdue ? Colors.red : null,
          ),
        ),
        subtitle: Text(
          "Due: ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}",
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onDelete != null)
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    if (category == 'School') return Icons.book;
    if (category == 'Health') return Icons.favorite;
    return Icons.person;
  }
}
