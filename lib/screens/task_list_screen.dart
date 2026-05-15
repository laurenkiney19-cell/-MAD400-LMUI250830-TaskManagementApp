import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'task_detail_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [];
  String _filter = 'All';
  String _searchQuery = '';

  final _searchController = TextEditingController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCategory = 'Personal';
  String _selectedPriority = 'Medium';
  DateTime? _selectedDueDate;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tasks.addAll([
      Task(
        title: 'Finish Flutter homework',
        description:
            'Complete the task manager app and submit it before Friday.',
        category: 'School',
        priority: 'High',
        dueDate: DateTime.now().add(const Duration(days: 2)),
      ),
      Task(
        title: 'Buy groceries',
        description: 'Get milk, bread, eggs, and vegetables for the week.',
        category: 'Personal',
        priority: 'Medium',
        dueDate: DateTime.now().add(const Duration(days: 1)),
      ),
      Task(
        title: 'Go for a run',
        description: 'Run 5 km in the park to stay healthy.',
        category: 'Health',
        priority: 'Low',
        dueDate: DateTime.now().add(const Duration(days: 3)),
      ),
    ]);
  }

  // Statistics Calculation [cite: 99-104]
  int get total => _tasks.length;
  int get completed => _tasks.where((t) => t.isCompleted).length;
  int get pending => total - completed;

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchLower = _searchQuery.toLowerCase();
    List<Task> filteredTasks = _tasks.where((t) {
      if (_filter == 'Pending' && t.isCompleted) return false;
      if (_filter == 'Completed' && !t.isCompleted) return false;
      if (_searchQuery.isNotEmpty) {
        final matchesTitle = t.title.toLowerCase().contains(searchLower);
        final matchesDescription = t.description.toLowerCase().contains(
          searchLower,
        );
        final matchesCategory = t.category.toLowerCase().contains(searchLower);
        if (!matchesTitle && !matchesDescription && !matchesCategory) {
          return false;
        }
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Manager"),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () => setState(
              () => _tasks.sort((a, b) => a.priority.compareTo(b.priority)),
            ), // [cite: 93-97]
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStatsBar(), // [cite: 99]
          _buildSearchBar(),
          _buildFilterRow(), // [cite: 85]
          Expanded(
            child: filteredTasks.isEmpty
                ? const Center(child: Text("No tasks yet!")) // [cite: 63]
                : ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];
                      return Dismissible(
                        // [cite: 61]
                        key: ValueKey(
                          task.title + task.dueDate.toIso8601String(),
                        ),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        secondaryBackground: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => setState(() => _tasks.remove(task)),
                        child: TaskCard(
                          task: task,
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) => TaskDetailScreen(task: task),
                              ),
                            ); // [cite: 62, 82]
                            setState(() {});
                          },
                          onDelete: () => setState(() => _tasks.remove(task)),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskSheet, // [cite: 65-66]
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          labelText: 'Search tasks',
          prefixIcon: const Icon(Icons.search),
          border: const OutlineInputBorder(),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() {
                    _searchQuery = '';
                    _searchController.clear();
                  }),
                )
              : null,
        ),
        onChanged: (value) => setState(() => _searchQuery = value),
      ),
    );
  }

  Widget _buildStatsBar() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Total: $total"),
              Text("Done: $completed"),
              Text("Pending: $pending"),
            ],
          ),
          LinearProgressIndicator(
            value: total == 0 ? 0 : completed / total,
          ), // [cite: 104-106]
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: ['All', 'Pending', 'Completed']
          .map(
            (f) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text(f),
                selected: _filter == f,
                onSelected: (s) => setState(() => _filter = f),
              ),
            ),
          )
          .toList(),
    );
  }

  Future<void> _showAddTaskSheet() async {
    _selectedCategory = 'Personal';
    _selectedPriority = 'Medium';
    _selectedDueDate = DateTime.now().add(const Duration(days: 1));
    _titleController.clear();
    _descriptionController.clear();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Add New Task',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: 'Title'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(labelText: 'Description'),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedCategory,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: const [
                      DropdownMenuItem(
                        value: 'Personal',
                        child: Text('Personal'),
                      ),
                      DropdownMenuItem(value: 'School', child: Text('School')),
                      DropdownMenuItem(value: 'Health', child: Text('Health')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedCategory = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedPriority,
                    decoration: const InputDecoration(labelText: 'Priority'),
                    items: const [
                      DropdownMenuItem(value: 'Low', child: Text('Low')),
                      DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'High', child: Text('High')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedPriority = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      _selectedDueDate == null
                          ? 'Choose a due date'
                          : 'Due date: ${_selectedDueDate!.day}/${_selectedDueDate!.month}/${_selectedDueDate!.year}',
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: _pickDueDate,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.validate() != true) {
                        return;
                      }

                      final dueDate =
                          _selectedDueDate ??
                          DateTime.now().add(const Duration(days: 1));
                      setState(() {
                        _tasks.add(
                          Task(
                            title: _titleController.text.trim(),
                            description: _descriptionController.text.trim(),
                            category: _selectedCategory,
                            priority: _selectedPriority,
                            dueDate: dueDate,
                          ),
                        );
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('Add Task'),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate:
          _selectedDueDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDueDate = picked;
      });
    }
  }
}
