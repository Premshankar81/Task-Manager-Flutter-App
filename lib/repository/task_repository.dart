import 'dart:convert';
import '../model/task.dart';
import '../model/TaskResponse.dart';
import '../services/task_service.dart';

class TaskRepository {
  final TaskService _service = TaskService();

  Future<List<Task>> getTasks() async {
    final res = await _service.fetchTasks();

    if (res.statusCode == 200) {
      final body = jsonDecode(res.body);
      TaskResponse response = TaskResponse.fromJson(body);
      return response.data;
    }
    return [];
  }

  Future<bool> addTask(String title) async {
    final res = await _service.addTask(title);
    return res.statusCode == 201;
  }

  Future<bool> updateTask(Task task) async {
    final res = await _service.updateTask(task);
    return res.statusCode == 200;
  }

  Future<bool> deleteTask(String id) async {
    final res = await _service.deleteTask(id);
    return res.statusCode == 200;
  }

  Future<bool> toggleTask(String id) async {
    final res = await _service.toggleTask(id);
    return res.statusCode == 200;
  }
}
