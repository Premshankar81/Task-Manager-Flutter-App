import 'package:flutter/material.dart';
import '../model/task.dart';
import '../repository/task_repository.dart';

class TaskProvider extends ChangeNotifier {
  final TaskRepository _repo = TaskRepository();

  List<Task> tasks = [];
  bool loading = false;

  Future<void> fetchTasks() async {
    loading = true;
    notifyListeners();

    tasks = await _repo.getTasks();

    loading = false;
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    bool success = await _repo.addTask(title);
    if (success) {
      await fetchTasks();
    }
  }

  Future<void> updateTask(Task task) async {
    bool success = await _repo.updateTask(task);
    if (success) {
      await fetchTasks();
    }
  }

  Future<void> deleteTask(String id) async {
    bool success = await _repo.deleteTask(id);
    if (success) {
      await fetchTasks();
    }
  }

  Future<void> toggleTask(String id) async {
    bool success = await _repo.toggleTask(id);
    if (success) {
      await fetchTasks();
    }
  }
}
