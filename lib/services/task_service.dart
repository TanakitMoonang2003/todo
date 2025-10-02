import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class TaskService {
  static const String baseUrl = 'http://localhost:3000/api/tasks';
  // Change this to your actual backend URL
  // static const String baseUrl = 'https://your-backend-url.com/api/tasks';

  String? _authToken;

  void setAuthToken(String? token) {
    _authToken = token;
  }

  Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
    };
    
    if (_authToken != null) {
      headers['Authorization'] = 'Bearer $_authToken';
    }
    
    return headers;
  }

  Future<List<Task>> getTasks() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Task.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load tasks');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }

  Future<Task> createTask({
    required String title,
    required TaskCategory category,
    DateTime? reminder,
  }) async {
    try {
      final taskData = {
        'title': title,
        'category': category.value,
        'reminder': reminder?.toIso8601String(),
      };

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: _headers,
        body: jsonEncode(taskData),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return Task.fromJson(data);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['statusMessage'] ?? 'Failed to create task');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }

  Future<Task> updateTask({
    required String taskId,
    String? title,
    TaskCategory? category,
    DateTime? reminder,
    bool? completed,
  }) async {
    try {
      final updateData = <String, dynamic>{};
      
      if (title != null) updateData['title'] = title;
      if (category != null) updateData['category'] = category.value;
      if (reminder != null) updateData['reminder'] = reminder.toIso8601String();
      if (completed != null) {
        updateData['completed'] = completed;
        if (completed) {
          updateData['completedAt'] = DateTime.now().toIso8601String();
        } else {
          updateData['completedAt'] = null;
        }
      }

      final response = await http.put(
        Uri.parse('$baseUrl/$taskId'),
        headers: _headers,
        body: jsonEncode(updateData),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Task.fromJson(data);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['statusMessage'] ?? 'Failed to update task');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/$taskId'),
        headers: _headers,
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['statusMessage'] ?? 'Failed to delete task');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }

  Future<Task> toggleTaskCompletion(String taskId, bool completed) async {
    try {
      final updateData = {
        'completed': completed,
        'completedAt': completed ? DateTime.now().toIso8601String() : null,
      };

      final response = await http.put(
        Uri.parse('$baseUrl/$taskId'),
        headers: _headers,
        body: jsonEncode(updateData),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Task.fromJson(data);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['statusMessage'] ?? 'Failed to toggle task');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }
}
