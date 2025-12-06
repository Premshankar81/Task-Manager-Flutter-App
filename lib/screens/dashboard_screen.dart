import 'package:flutter/material.dart';
import 'package:task_manager/model/task.dart';
import 'package:task_manager/provider/auth_provider.dart';
import 'package:task_manager/provider/task_provoder.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 1));
      context.read<TaskProvider>().fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>();
    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF377DFF),
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();
              Navigator.pushReplacementNamed(context, "/login");
            },
          ),
        ],
      ),
      body: tasks.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => context.read<TaskProvider>().fetchTasks(),
              child: ListView.builder(
                itemCount: tasks.tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks.tasks[index];
                  return ListTile(
                    title: Text(task.title),
                    trailing: Checkbox(
                      value: task.completed,
                      onChanged: (_) async {
                        await tasks.toggleTask(task.id!);
                      },
                    ),
                    onLongPress: () => _showTaskOptions(context, task),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _addTaskDialog(context),
      ),
    );
  }

  void _addTaskDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Task"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Task Title"),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF377DFF),
              padding: EdgeInsets.all(5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
            child: const Text("Add", style: TextStyle(color: Colors.white)),
            onPressed: () async {
              await context.read<TaskProvider>().addTask(controller.text);
              Navigator.pop(context);
              context.read<TaskProvider>().fetchTasks();
            },
          ),
        ],
      ),
    );
  }

  void _showTaskOptions(BuildContext context, Task task) {
    final provider = context.read<TaskProvider>();
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.edit),
                title: Text("Edit Task"),
                onTap: () async {
                  Navigator.pop(context);
                  _editTaskDialog(task, provider);
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text("Delete Task", style: TextStyle(color: Colors.red)),
                onTap: () async {
                  Navigator.pop(context);
                  await provider.deleteTask(task.id);
                  provider.fetchTasks();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _editTaskDialog(Task task, TaskProvider provider) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Task Title"),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF377DFF),
              padding: EdgeInsets.all(5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
            child: const Text("Edit", style: TextStyle(color: Colors.white)),
            onPressed: () async {
              task.title = controller.text;
              await provider.updateTask(task);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
