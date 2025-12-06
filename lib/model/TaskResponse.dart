import 'package:task_manager/model/task.dart';

class TaskResponse {
  final bool success;
  final int statusCode;
  final String message;
  final List<Task> data;

  TaskResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory TaskResponse.fromJson(Map<String, dynamic> json) {
    return TaskResponse(
      success: json['success'] ?? false,
      statusCode: json['status_code'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List).map((e) => Task.fromJson(e)).toList(),
    );
  }
}
