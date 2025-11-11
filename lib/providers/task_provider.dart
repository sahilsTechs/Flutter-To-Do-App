import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../services/hive_service.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  TaskProvider() {
    loadTasks();
  }

  void loadTasks() {
    _tasks = HiveService.getAllTasks();
    // sort by createdAt descending
    _tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    notifyListeners();
  }

  // fixed: safely return null when not found
  Task? getById(int id) {
    try {
      return _tasks.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addTask(String title, String? description) async {
    final id = _generateId();
    final task = Task(id: id, title: title, description: description);
    await HiveService.addTask(task);
    _tasks.insert(0, task);
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    await HiveService.updateTask(task);
    final idx = _tasks.indexWhere((t) => t.id == task.id);
    if (idx != -1) _tasks[idx] = task;
    notifyListeners();
  }

  Future<void> deleteTask(int id) async {
    await HiveService.deleteTask(id);
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  Future<void> toggleComplete(Task task) async {
    task.completed = !task.completed;
    await updateTask(task);
  }

  List<Task> search(String q) {
    if (q.isEmpty) return tasks;
    final low = q.toLowerCase();
    return _tasks
        .where(
          (t) =>
              t.title.toLowerCase().contains(low) ||
              (t.description ?? '').toLowerCase().contains(low),
        )
        .toList();
  }

  int _generateId() {
    if (_tasks.isEmpty) return 1;
    final existing = _tasks.map((t) => t.id).toList();
    return (existing.reduce((a, b) => a > b ? a : b)) + 1;
  }
}
