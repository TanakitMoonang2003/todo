import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';

class TaskProvider with ChangeNotifier {
  final TaskService _taskService;

  TaskProvider(this._taskService);

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Filtered tasks
  List<Task> get completedTasks => _tasks.where((task) => task.completed).toList();
  List<Task> get pendingTasks => _tasks.where((task) => !task.completed).toList();

  // Tasks by category
  List<Task> getWorkTasks() => _tasks.where((task) => task.category == TaskCategory.work).toList();
  List<Task> getStudyTasks() => _tasks.where((task) => task.category == TaskCategory.study).toList();
  List<Task> getPersonalTasks() => _tasks.where((task) => task.category == TaskCategory.personal).toList();

  // Update auth token
  void updateAuthToken(String? token) {
    _taskService.setAuthToken(token);
  }

  // Load tasks
  Future<void> loadTasks() async {
    _setLoading(true);
    _clearError();

    try {
      _tasks = await _taskService.getTasks();
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Create task
  Future<bool> createTask({
    required String title,
    required TaskCategory category,
    DateTime? reminder,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final newTask = await _taskService.createTask(
        title: title,
        category: category,
        reminder: reminder,
      );
      
      _tasks.add(newTask);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Update task
  Future<bool> updateTask({
    required String taskId,
    String? title,
    TaskCategory? category,
    DateTime? reminder,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final updatedTask = await _taskService.updateTask(
        taskId: taskId,
        title: title,
        category: category,
        reminder: reminder,
      );

      final index = _tasks.indexWhere((task) => task.id == taskId);
      if (index != -1) {
        _tasks[index] = updatedTask;
        notifyListeners();
      }
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Toggle task completion
  Future<bool> toggleTaskCompletion(String taskId) async {
    final taskIndex = _tasks.indexWhere((task) => task.id == taskId);
    if (taskIndex == -1) return false;

    final task = _tasks[taskIndex];
    _setLoading(true);
    _clearError();

    try {
      final updatedTask = await _taskService.toggleTaskCompletion(
        taskId,
        !task.completed,
      );

      _tasks[taskIndex] = updatedTask;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Delete task
  Future<bool> deleteTask(String taskId) async {
    _setLoading(true);
    _clearError();

    try {
      await _taskService.deleteTask(taskId);
      _tasks.removeWhere((task) => task.id == taskId);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }

  // Get task by ID
  Task? getTaskById(String taskId) {
    try {
      return _tasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }

  // Get tasks with reminders
  List<Task> getTasksWithReminders() {
    return _tasks.where((task) => task.reminder != null).toList();
  }

  // Get tasks due today
  List<Task> getTasksDueToday() {
    final today = DateTime.now();
    return _tasks.where((task) {
      if (task.reminder == null) return false;
      final taskDate = task.reminder!;
      return taskDate.year == today.year &&
             taskDate.month == today.month &&
             taskDate.day == today.day;
    }).toList();
  }
}
