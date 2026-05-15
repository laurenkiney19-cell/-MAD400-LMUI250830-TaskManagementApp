class Task {
  String title;
  String description;
  String category; // e.g., School, Personal, Health
  String priority; // Low, Medium, High
  DateTime dueDate;
  bool isCompleted;

  Task({
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.dueDate,
    this.isCompleted = false,
  });
}
