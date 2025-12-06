import '../services/api_client.dart';
import '../model/task.dart';
import 'package:http/http.dart';

class TaskService {
  final ApiClient _client = ApiClient();

  Future<Response> fetchTasks() async {
    return await _client.get('/tasks/getTask');
  }

  Future<Response> addTask(String title) async {
    return await _client.post('/tasks/addTask', body: {"title": title});
  }

  Future<Response> updateTask(Task task) async {
    return await _client.put(
      '/tasks/updateTask/${task.id}',
      body: task.toJson(),
    );
  }

  Future<Response> deleteTask(String id) async {
    return await _client.delete('/tasks/deleteTask/$id');
  }

  Future<Response> toggleTask(String id) async {
    return await _client.put('/tasks/toggleTask/$id');
  }
}
