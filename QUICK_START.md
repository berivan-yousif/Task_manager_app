# Quick Start Guide - Flutter Task Manager

## 🚀 Get Up and Running in 5 Minutes

### Step 1: Install Dependencies
```bash
cd c:\Users\Administrator\Desktop\assigment_2\assigment2
flutter pub get
```

### Step 2: Run the App
```bash
flutter run
```

### Step 3: Explore Features

#### 🏠 Home Screen
- View all tasks
- Filter by priority level
- See task statistics (Total & Completed)
- Mark tasks as complete with checkbox
- Tap a task to view details

#### ➕ Add New Task
- Click the floating action button (+)
- Enter title and description
- Select priority (Low, Medium, High)
- Click "Add Task"

#### 📝 Task Details
- View complete task information
- Edit title, description, and priority
- Toggle completion status
- Delete task
- See creation and completion timestamps

#### 🌙 Dark Mode
- Click theme icon in AppBar
- Preference automatically saved

## 📊 Task Priority Levels

| Level | Color | Use Case |
|-------|-------|----------|
| **Low** | 🟢 Green | Non-urgent tasks |
| **Medium** | 🟠 Orange | Standard tasks |
| **High** | 🔴 Red | Urgent tasks |

## 💾 Data Persistence

Tasks are automatically saved to local storage using GetStorage. All data persists between app sessions.

## 📁 Project Files Overview

```
lib/
├── main.dart                    # App entry point
├── controllers/
│   ├── task_controller.dart    # Manages tasks, filtering, storage
│   └── theme_controller.dart   # Manages dark mode
├── models/
│   └── task.dart               # Task class with serialization
├── screens/
│   ├── splash_screen.dart      # 3-second loading screen
│   ├── home_screen.dart        # Main task list view
│   ├── add_task_screen.dart    # Create new tasks
│   └── task_details_screen.dart # View/edit tasks
├── routes/
│   ├── app_routes.dart         # Route constants
│   └── app_pages.dart          # GetX routing config
└── widgets/
    └── task_widgets.dart       # Reusable components
```

## 🎯 Key Features Implemented

✅ **GetX Routing** - Named routes with smooth transitions
✅ **State Management** - Reactive data with Obx
✅ **Local Storage** - GetStorage for persistence
✅ **Dark Mode** - Toggle theme with persistent preference
✅ **Priority Filtering** - Filter tasks by priority level
✅ **CRUD Operations** - Create, read, update, delete tasks
✅ **Task Statistics** - Real-time task counters
✅ **Responsive UI** - Material Design 3 interface

## 🔄 App Flow

```
Splash Screen (3 sec)
       ↓
Home Screen (Task List + Filtering)
   ↙         ↓        ↘
Add Task   Edit Task   View Details
```

## 📱 Navigation

```dart
// Go to home
Get.toNamed(AppRoutes.HOME);

// Go to add task
Get.toNamed(AppRoutes.ADD_TASK);

// Go to task details (with task ID)
Get.toNamed(AppRoutes.TASK_DETAILS, arguments: taskId);
```

## 🔧 Common Tasks

### Add a Task Programmatically
```dart
final taskController = Get.find<TaskController>();
taskController.addTask(
  title: 'Buy Groceries',
  description: 'Milk, bread, eggs',
  priority: TaskPriority.medium,
);
```

### Filter by Priority
```dart
taskController.filterByPriority(TaskPriority.high);
```

### Toggle Dark Mode
```dart
final themeController = Get.find<ThemeController>();
themeController.toggleTheme();
```

### Get Task by ID
```dart
final task = taskController.getTaskById(taskId);
```

## 🐛 Troubleshooting

**App not starting?**
```bash
flutter clean
flutter pub get
flutter run
```

**GetStorage error?**
- Ensure `await GetStorage.init()` is called in `main()`

**Navigation not working?**
- Check route names match between `AppRoutes` and `AppPages`
- Verify controller is initialized with `Get.put()`

## 📚 Dependencies Used

| Package | Version | Purpose |
|---------|---------|---------|
| get | ^4.6.6 | Routing & state management |
| get_storage | ^2.1.1 | Local data persistence |
| uuid | ^4.0.0 | Generate unique task IDs |

## 🎨 UI Components

### Widgets Used
- `GetMaterialApp` - GetX wrapper for MaterialApp
- `Obx` - Reactive widget builder
- `GetPage` - Route definition
- `FilterChip` - Priority filter buttons
- `Card` - Task cards
- `ElevatedButton` - Action buttons
- `Switch` - Task completion toggle

### Colors
- Primary: Blue (Tasks, buttons)
- Success: Green (Low priority, complete)
- Warning: Orange (Medium priority)
- Danger: Red (High priority)

## ⚡ Performance

- Lazy initialization of controllers
- Efficient list building with indexed approach
- Reactive updates only where needed
- Local storage caching

## 📖 Documentation Files

- **README_DETAILED.md** - Comprehensive documentation
- **GITHUB_SETUP.md** - GitHub repository setup guide
- **QUICK_START.md** - This file

## 🔐 Local Storage Structure

Tasks are stored as JSON array:
```json
[
  {
    "id": "uuid",
    "title": "Task Name",
    "description": "Task Description",
    "priority": "TaskPriority.high",
    "isCompleted": false,
    "createdAt": "2025-12-14T10:30:00.000Z",
    "completedAt": null
  }
]
```

## 🚀 Next Steps

1. **Run the app** - `flutter run`
2. **Add some tasks** - Test all features
3. **Try dark mode** - Toggle theme
4. **Filter tasks** - Use priority filters
5. **Set up GitHub** - Follow GITHUB_SETUP.md

## 💡 Tips & Tricks

- Tasks are sorted by creation time
- Completed tasks are permanently marked
- Filtering preserves task order
- Theme preference saves automatically
- All data persists without backend

## 📞 Support

For detailed documentation, see **README_DETAILED.md**

Happy task managing! 🎉
