import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../services/notification_service.dart';

enum SortOption { date, priority, title }

class TaskController extends GetxController {
  final storage = GetStorage();
  final _tasks = <Task>[].obs;
  final _filteredTasks = <Task>[].obs;
  final _selectedPriority = Rx<TaskPriority?>(null);
  final _selectedCategory = Rx<TaskCategory?>(null);
  final _searchQuery = ''.obs;
  final _sortOption = SortOption.date.obs;

  List<Task> get tasks => _tasks;
  List<Task> get filteredTasks => _filteredTasks;
  TaskPriority? get selectedPriority => _selectedPriority.value;
  TaskCategory? get selectedCategory => _selectedCategory.value;
  String get searchQuery => _searchQuery.value;
  SortOption get sortOption => _sortOption.value;

  @override
  void onInit() {
    super.onInit();
    _loadTasksFromStorage();
    _rescheduleNotifications();
  }

  /// Load tasks from local storage
  void _loadTasksFromStorage() {
    final tasksList = storage.read('tasks') as List? ?? [];
    _tasks.value = tasksList
        .map((task) => Task.fromJson(Map<String, dynamic>.from(task as Map)))
        .toList();
    _applyFilters();
  }

  /// Save tasks to local storage
  void _saveTasksToStorage() {
    storage.write('tasks', _tasks.map((task) => task.toJson()).toList());
  }

  /// Reschedule all notifications for tasks with reminders
  Future<void> _rescheduleNotifications() async {
    final notificationService = NotificationService();
    for (final task in _tasks) {
      if (task.hasReminder && task.dueDate != null && !task.isCompleted) {
        await notificationService.scheduleNotification(
          id: task.id.hashCode,
          title: '📌 Task Reminder',
          body: task.title,
          scheduledTime: task.dueDate!,
        );
      }
    }
  }

  /// Add a new task
  void addTask({
    required String title,
    required String description,
    required TaskPriority priority,
    TaskCategory category = TaskCategory.personal,
    DateTime? dueDate,
    bool hasReminder = false,
  }) {
    final newTask = Task(
      id: const Uuid().v4(),
      title: title,
      description: description,
      priority: priority,
      category: category,
      dueDate: dueDate,
      hasReminder: hasReminder,
      createdAt: DateTime.now(),
    );
    _tasks.add(newTask);
    
    // Schedule notification if reminder is enabled
    if (hasReminder && dueDate != null) {
      NotificationService().scheduleNotification(
        id: newTask.id.hashCode,
        title: '📌 Task Reminder',
        body: title,
        scheduledTime: dueDate,
      );
    }
    
    _applyFilters();
    _saveTasksToStorage();
  }

  /// Update an existing task
  void updateTask({
    required String id,
    String? title,
    String? description,
    TaskPriority? priority,
    TaskCategory? category,
    bool? isCompleted,
    DateTime? dueDate,
    bool? hasReminder,
  }) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      final oldTask = _tasks[index];
      final updatedTask = oldTask.copyWith(
        title: title,
        description: description,
        priority: priority,
        category: category,
        isCompleted: isCompleted,
        completedAt: isCompleted == true ? DateTime.now() : null,
        dueDate: dueDate,
        hasReminder: hasReminder,
      );
      
      _tasks[index] = updatedTask;
      
      // Update notification
      if (isCompleted == true) {
        // Cancel notification if task is completed
        NotificationService().cancelNotification(id.hashCode);
      } else if (hasReminder == true && (dueDate ?? updatedTask.dueDate) != null) {
        // Schedule or reschedule notification
        NotificationService().scheduleNotification(
          id: id.hashCode,
          title: '📌 Task Reminder',
          body: title ?? updatedTask.title,
          scheduledTime: dueDate ?? updatedTask.dueDate!,
        );
      } else if (hasReminder == false) {
        // Cancel notification if reminder is disabled
        NotificationService().cancelNotification(id.hashCode);
      }
      
      _applyFilters();
      _saveTasksToStorage();
    }
  }

  /// Delete a task
  void deleteTask(String id) {
    // Cancel notification when task is deleted
    NotificationService().cancelNotification(id.hashCode);
    _tasks.removeWhere((task) => task.id == id);
    _applyFilters();
    _saveTasksToStorage();
  }

  /// Toggle task completion status
  void toggleTaskCompletion(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    updateTask(
      id: id,
      isCompleted: !task.isCompleted,
    );
  }

  /// Filter tasks by priority
  void filterByPriority(TaskPriority? priority) {
    _selectedPriority.value = priority;
    _applyFilters();
  }

  /// Filter tasks by category
  void filterByCategory(TaskCategory? category) {
    _selectedCategory.value = category;
    _applyFilters();
  }

  /// Search tasks
  void searchTasks(String query) {
    _searchQuery.value = query.toLowerCase();
    _applyFilters();
  }

  /// Change sort option
  void changeSortOption(SortOption option) {
    _sortOption.value = option;
    _applyFilters();
  }

  /// Apply filters to tasks
  void _applyFilters() {
    var result = List<Task>.from(_tasks);

    // Apply priority filter
    if (_selectedPriority.value != null) {
      result = result
          .where((task) => task.priority == _selectedPriority.value)
          .toList();
    }

    // Apply category filter
    if (_selectedCategory.value != null) {
      result = result
          .where((task) => task.category == _selectedCategory.value)
          .toList();
    }

    // Apply search filter
    if (_searchQuery.value.isNotEmpty) {
      result = result.where((task) {
        return task.title.toLowerCase().contains(_searchQuery.value) ||
            task.description.toLowerCase().contains(_searchQuery.value);
      }).toList();
    }

    // Apply sorting
    switch (_sortOption.value) {
      case SortOption.date:
        result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case SortOption.priority:
        result.sort((a, b) => b.priority.index.compareTo(a.priority.index));
        break;
      case SortOption.title:
        result.sort((a, b) => a.title.compareTo(b.title));
        break;
    }

    _filteredTasks.value = result;
  }

  /// Get a task by ID
  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get tasks count by priority
  int getTaskCountByPriority(TaskPriority priority) {
    return _tasks.where((task) => task.priority == priority).length;
  }

  /// Get tasks count by category
  int getTaskCountByCategory(TaskCategory category) {
    return _tasks.where((task) => task.category == category).length;
  }

  /// Get completed tasks count
  int getCompletedTasksCount() {
    return _tasks.where((task) => task.isCompleted).length;
  }

  /// Get total tasks count
  int getTotalTasksCount() {
    return _tasks.length;
  }
}
