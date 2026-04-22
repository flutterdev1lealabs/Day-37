class TaskController {
  List<String> tasks = ["Learn Flutter", "Study MVC"];      // 1. The Data (Internal State)

  void addTask(String newTask) {      // 2. Logic: Add a Task
    if (newTask.isNotEmpty) {
      tasks.add(newTask);
    }
  }

  void deleteTask(int index) {      // 3. Logic: Delete a Task
    tasks.removeAt(index);
  }
}