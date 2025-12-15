# Task Manager App - Flutter + GetX

A comprehensive Flutter task management application built with GetX state management, featuring dark mode, priority filtering, and local storage persistence.

## Features

### ✅ Core Features
- **Task Management**: Create, read, update, and delete tasks
- **Local Storage**: Persistent data storage using GetStorage
- **Priority Levels**: Tasks with Low, Medium, and High priority levels
- **Task Filtering**: Filter tasks by priority level with real-time statistics
- **Task Status**: Mark tasks as completed or pending
- **Responsive UI**: Beautiful Material Design 3 interface

### 🎨 UI/UX Features
- **Dark Mode**: Toggle between light and dark themes with persistent preference
- **Splash Screen**: Animated splash screen with 3-second loading animation
- **Navigation**: Smooth transitions between screens using GetX routing
- **Empty States**: User-friendly empty state messages
- **Real-time Updates**: Instant UI updates using Obx reactive widgets

### 📱 Screens
1. **Splash Screen** - Loading animation (3 seconds)
2. **Home Screen** - Task list with filtering and statistics
3. **Add Task Screen** - Create new tasks with priority selection
4. **Task Details Screen** - View, edit, and delete tasks

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── controllers/
│   ├── task_controller.dart # Task state management
│   └── theme_controller.dart # Theme management
├── models/
│   └── task.dart            # Task model with serialization
├── screens/
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   ├── add_task_screen.dart
│   └── task_details_screen.dart
├── routes/
│   ├── app_routes.dart      # Route constants
│   └── app_pages.dart       # GetX route configuration
└── widgets/
    └── task_widgets.dart    # Reusable UI components
```

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- An IDE (Android Studio, VS Code, or IntelliJ)

### Installation

1. **Clone or extract the project**
   ```bash
   cd assigment2
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6              # State management & routing
  get_storage: ^2.1.1      # Local storage
  uuid: ^4.0.0             # Generate unique IDs
```

## Usage

### Adding a Task
1. Tap the **+** floating action button on the Home screen
2. Enter task title and description
3. Select priority level (Low, Medium, High)
4. Tap "Add Task"

### Viewing Task Details
1. Tap any task card from the list
2. View full details, edit, or mark as complete
3. Delete task using the delete icon

### Filtering Tasks
1. Use the filter chips at the top of the Home screen
2. "All Tasks" - Shows all tasks
3. Priority filters - Show tasks by priority level
4. Statistics show count of tasks per priority

### Dark Mode
- Tap the theme toggle icon in the AppBar
- Theme preference is saved automatically

## Architecture

### State Management (GetX)
- **TaskController**: Manages all task operations and local storage
- **ThemeController**: Manages theme preference and persistence

### Data Models
- **Task**: Enum for priority levels and Task class with JSON serialization
- Complete CRUD operations with timestamp tracking

### Routing
- GetX named routing for type-safe navigation
- Smooth transitions between screens
- Parameters passed through Get.arguments

## Key Implementation Details

### 1. GetX Routing Setup
```dart
GetMaterialApp(
  initialRoute: AppPages.INITIAL,
  getPages: AppPages.routes,
)
```

### 2. State Management with Obs
```dart
final _tasks = <Task>[].obs;
final _filteredTasks = <Task>[].obs;
final _selectedPriority = Rx<TaskPriority?>(null);
```

### 3. Local Storage Integration
```dart
void _saveTasksToStorage() {
  storage.write('tasks', _tasks.map((task) => task.toJson()).toList());
}
```

### 4. Dark Mode Toggle
```dart
themeController.toggleTheme();
Get.changeTheme(getTheme());
```

### 5. Priority Filtering
```dart
void filterByPriority(TaskPriority? priority) {
  _selectedPriority.value = priority;
  _applyFilters();
}
```

## Future Enhancements

- [ ] Task categories/labels
- [ ] Due dates and reminders
- [ ] Task notes/attachments
- [ ] Search functionality
- [ ] Cloud synchronization
- [ ] Recurring tasks
- [ ] Task history/undo
- [ ] Export/Import tasks

## Testing

To run tests (when implemented):
```bash
flutter test
```

## Troubleshooting

### App crashes on startup
- Run `flutter clean` then `flutter pub get`
- Ensure all imports are correct

### GetStorage initialization fails
- Make sure `await GetStorage.init()` is called before `runApp()`

### Routing issues
- Verify route names match between `AppRoutes` and `AppPages`
- Check that arguments are passed with `Get.arguments`

## Performance Tips

- Lazy initialization of controllers: `Get.lazyPut()`
- Use Obx only for widgets that need reactive updates
- List builder uses indexed approach for efficiency

## Code Style

Following Dart and Flutter best practices:
- Const constructors for immutable widgets
- Proper disposal of resources
- Type safety with explicit type annotations
- Clear separation of concerns

## Contributing

When contributing:
1. Follow the existing code structure
2. Use meaningful variable names
3. Add comments for complex logic
4. Test changes thoroughly

## License

This project is part of an assignment.

## Support

For issues or questions:
1. Check the troubleshooting section
2. Review the code comments
3. Ensure all dependencies are installed

---

**Created**: December 14, 2025
**Flutter Version**: 3.9.2+
**Dart Version**: 3.9.2+
