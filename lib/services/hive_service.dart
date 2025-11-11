import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class HiveService {
  static const String boxName = 'tasksBox';

  static Future<void> init() async {
    await Hive.initFlutter();
    // Register adapter only once
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskAdapter());
    }
    await Hive.openBox<Task>(boxName);
  }

  static Box<Task> get box => Hive.box<Task>(boxName);

  static List<Task> getAllTasks() {
    return box.values.toList();
  }

  static Future<void> addTask(Task task) async {
    await box.put(task.id, task);
  }

  static Future<void> updateTask(Task task) async {
    await box.put(task.id, task);
  }

  static Future<void> deleteTask(int id) async {
    await box.delete(id);
  }
}
