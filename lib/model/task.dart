class Task {
  final String id;
  String title;
  bool completed;

  Task({required this.id, required this.title, required this.completed});

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      completed: json['completed'] == 1 ? true : false,
    );
  }

  Map<String, dynamic> toJson() => {
    "title": title,
    "completed": completed ? 1 : 0,
  };
}
