import 'package:flutter/material.dart';
import 'package:day37/controller/task_controller.dart';// Importing the Brain(controller)

class TaskView extends StatefulWidget {
  const TaskView({super.key});

  @override
  State<TaskView> createState() => _TaskViewState();
}

class _TaskViewState extends State<TaskView> {
  // 1. Instantiate the Controller
  final TaskController _controller = TaskController();
  final TextEditingController _textController = TextEditingController();

  void _updateUI() {
    // We call setState to tell Flutter the Controller's data changed
    setState(() {}); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Manager MVC")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(hintText: "Enter task..."),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    _controller.addTask(_textController.text);          // 2. View calls Controller logic
                    _textController.clear();
                    _updateUI(); // Refresh UI
                  },
                ),
              ],
            ),
          ),
          // 3. View displays Controller data
          Expanded(
            child: ListView.builder(
              itemCount: _controller.tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_controller.tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _controller.deleteTask(index);
                      _updateUI();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}