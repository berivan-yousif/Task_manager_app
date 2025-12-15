# Architecture Overview

## Project Structure Visualization

```
┌─────────────────────────────────────────────────────────────────┐
│                        FLUTTER TASK MANAGER                      │
└─────────────────────────────────────────────────────────────────┘

                             main.dart
                                 ↓
                    ┌────────────────────────┐
                    │    MainApp (Widget)    │
                    │  - GetMaterialApp      │
                    │  - Theme Management    │
                    │  - Route Configuration │
                    └────────────────────────┘
                                 ↓
                    ┌────────────────────────┐
                    │ Controllers (GetX)     │
                    ├────────────────────────┤
                    │ TaskController         │
                    │ - CRUD Operations      │
                    │ - Filter Management    │
                    │ - Storage Persistence  │
                    │                        │
                    │ ThemeController        │
                    │ - Theme Toggle         │
                    │ - Preference Storage   │
                    └────────────────────────┘
                                 ↓
                    ┌────────────────────────┐
                    │   Route Management     │
                    ├────────────────────────┤
                    │ AppRoutes (Constants)  │
                    │ AppPages (GetPage)     │
                    └────────────────────────┘
                                 ↓
                ┌──────────────────────────────────────┐
                │          UI Screens                  │
                ├──────────────────────────────────────┤
                │ 1. SplashScreen (3 sec)              │
                │ 2. HomeScreen (Task List + Filter)   │
                │ 3. AddTaskScreen (Create)            │
                │ 4. TaskDetailsScreen (CRUD)          │
                └──────────────────────────────────────┘
                                 ↓
                    ┌────────────────────────┐
                    │    Data Layer          │
                    ├────────────────────────┤
                    │ Task Model             │
                    │ - toJson()             │
                    │ - fromJson()           │
                    │ - copyWith()           │
                    │                        │
                    │ GetStorage             │
                    │ - Persist Tasks        │
                    │ - Persist Theme        │
                    └────────────────────────┘
```

## State Management Flow

```
┌─────────────────────────────────────────────────────────┐
│         TaskController (GetX GetxController)             │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  Observable Properties (Obx):                           │
│  ┌────────────────────────────────────────────────┐    │
│  │ _tasks: List<Task>.obs                         │    │
│  │ _filteredTasks: List<Task>.obs                 │    │
│  │ _selectedPriority: Rx<TaskPriority?>(null)     │    │
│  └────────────────────────────────────────────────┘    │
│                                                          │
│  Methods:                                              │
│  ┌────────────────────────────────────────────────┐    │
│  │ • addTask()           → Create                 │    │
│  │ • updateTask()        → Update                 │    │
│  │ • deleteTask()        → Delete                 │    │
│  │ • getTaskById()       → Retrieve               │    │
│  │ • toggleTaskCompletion() → Toggle Status       │    │
│  │ • filterByPriority()  → Filter & Refresh      │    │
│  │ • getTaskCountByPriority() → Statistics       │    │
│  └────────────────────────────────────────────────┘    │
│                                                          │
│  Storage Operations:                                   │
│  ┌────────────────────────────────────────────────┐    │
│  │ _loadTasksFromStorage() → Loads on init       │    │
│  │ _saveTasksToStorage()   → Saves on change     │    │
│  └────────────────────────────────────────────────┘    │
│                                                          │
└─────────────────────────────────────────────────────────┘
            ↓
┌─────────────────────────────────────────────────────────┐
│       Screens React to State Changes (Obx)             │
├─────────────────────────────────────────────────────────┤
│ HomeScreen:    filteredTasks, selectedPriority         │
│ AddTaskScreen: Form state                              │
│ TaskDetailsScreen: task data, completion status        │
└─────────────────────────────────────────────────────────┘
            ↓
┌─────────────────────────────────────────────────────────┐
│           Local Storage (GetStorage)                    │
├─────────────────────────────────────────────────────────┤
│ Key: 'tasks' → List<Map> of Task.toJson()              │
│ Key: 'isDarkMode' → bool (Theme preference)            │
└─────────────────────────────────────────────────────────┘
```

## Data Model - Task Class

```
┌──────────────────────────────────────┐
│       enum TaskPriority              │
├──────────────────────────────────────┤
│ - low (Green)                        │
│ - medium (Orange)                    │
│ - high (Red)                         │
└──────────────────────────────────────┘

┌──────────────────────────────────────┐
│       class Task                     │
├──────────────────────────────────────┤
│ id: String (UUID)                    │
│ title: String                        │
│ description: String                  │
│ priority: TaskPriority               │
│ isCompleted: bool                    │
│ createdAt: DateTime                  │
│ completedAt: DateTime?               │
├──────────────────────────────────────┤
│ Methods:                             │
│ toJson() → Map<String, dynamic>      │
│ fromJson() → Task (factory)          │
│ copyWith() → Task (new instance)     │
└──────────────────────────────────────┘
```

## Routing Architecture

```
┌─────────────────────────────────────────────────┐
│           AppRoutes (Constants)                 │
├─────────────────────────────────────────────────┤
│ static const SPLASH = '/splash'                 │
│ static const HOME = '/home'                     │
│ static const ADD_TASK = '/add-task'             │
│ static const TASK_DETAILS = '/task-details'     │
└─────────────────────────────────────────────────┘
                      ↓
┌─────────────────────────────────────────────────┐
│         AppPages (GetX GetPage List)            │
├─────────────────────────────────────────────────┤
│ [                                               │
│   GetPage(                                      │
│     name: '/splash',                            │
│     page: () => SplashScreen(),                 │
│     transition: Transition.fade                 │
│   ),                                            │
│   ...                                           │
│ ]                                               │
└─────────────────────────────────────────────────┘
                      ↓
┌─────────────────────────────────────────────────┐
│      GetMaterialApp Router                      │
├─────────────────────────────────────────────────┤
│ initialRoute: AppPages.INITIAL                  │
│ getPages: AppPages.routes                       │
└─────────────────────────────────────────────────┘
```

## Navigation Flow

```
SPLASH SCREEN (3 sec)
    │
    └─→ Get.offNamed(AppRoutes.HOME)
         │
         ├─→ FAB Click ──→ Get.toNamed(AppRoutes.ADD_TASK)
         │                  │
         │                  └─→ Task Added ──→ Get.back()
         │
         └─→ Task Tap ──→ Get.toNamed(AppRoutes.TASK_DETAILS, arguments: taskId)
                           │
                           ├─→ Task Updated ──→ Get.back()
                           └─→ Task Deleted ──→ Get.back() ──→ Get.back()
```

## Widget Tree - Home Screen

```
Scaffold
├── AppBar
│   ├── Title: "My Tasks"
│   └── Actions
│       └── IconButton (Theme Toggle)
├── Body
│   └── Column
│       ├── Padding
│       │   └── SingleChildScrollView (horizontal)
│       │       └── Row (Filter Chips)
│       │           ├── FilterChip ("All Tasks")
│       │           ├── FilterChip ("Low")
│       │           ├── FilterChip ("Medium")
│       │           └── FilterChip ("High")
│       ├── Padding
│       │   └── Row (Statistics)
│       │       ├── Column (Total Tasks)
│       │       └── Column (Completed)
│       └── Expanded
│           └── Obx
│               └── ListView (Task List)
│                   └── TaskCard (repeated)
└── FloatingActionButton (+)
```

## Component Hierarchy - Task Card

```
TaskCard (StatelessWidget)
└── GestureDetector
    └── Card
        └── Padding
            └── Row
                ├── Checkbox (toggleCompletion)
                └── Expanded
                    └── Column
                        ├── Text (title)
                        ├── Text (description)
                        └── PriorityIndicator
                            └── Container
                                ├── Circle (colored)
                                └── Text (priority)
```

## Theme Architecture

```
┌──────────────────────────────────────┐
│   ThemeController (GetxController)   │
├──────────────────────────────────────┤
│ _isDarkMode: RxBool                  │
├──────────────────────────────────────┤
│ Methods:                             │
│ toggleTheme()                        │
│ getTheme() → ThemeData               │
├──────────────────────────────────────┤
│ Storage:                             │
│ save('isDarkMode') on toggle        │
│ load('isDarkMode') on init          │
└──────────────────────────────────────┘
         ↓                  ↓
    Light Theme        Dark Theme
    (Blue-based)      (Grey-based)
    - Colors.blue     - Colors.grey.shade900
    - Colors.white    - Colors.grey.shade800
    - AppBar blue     - AppBar dark grey
```

## Data Flow - Adding a Task

```
User Input
    ↓
AddTaskScreen (TextEditingControllers)
    ↓ (User submits)
TaskController.addTask()
    ├─ Creates new Task with UUID
    ├─ Adds to _tasks.obs
    ├─ Calls _applyFilters()
    ├─ Calls _saveTasksToStorage()
    └─→ GetStorage writes JSON
         ↓
    HomeScreen (Obx listening to _filteredTasks)
         ├─ Updates ListView
         ├─ Updates statistics
         └─ Displays new task
```

## Filtering Logic

```
User selects priority filter
        ↓
TaskController.filterByPriority(TaskPriority?)
        ├─ Sets _selectedPriority.value
        └─ Calls _applyFilters()
            ├─ If null: copy all _tasks
            └─ If selected: filter matching _tasks
                ↓
         _filteredTasks.obs updated
                ↓
    HomeScreen (Obx) rebuilds ListView
                ↓
    Only matching tasks displayed
```

## Error Handling Flow

```
User Action
    ↓
Validation Check
    ├─ ✓ Valid ──→ Process ──→ Success Snackbar
    └─ ✗ Invalid ──→ Error Snackbar ──→ User corrects
```

---

This architecture provides:
- ✅ Clear separation of concerns
- ✅ Reactive state management
- ✅ Persistent local storage
- ✅ Type-safe routing
- ✅ Reusable components
- ✅ Scalable structure
