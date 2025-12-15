# Running Your Flutter Task Manager App

## 🎯 Complete Step-by-Step Instructions

### Prerequisites Check

Before running the app, ensure you have:

- ✅ Flutter SDK installed (`flutter --version`)
- ✅ Dart SDK installed (`dart --version`)
- ✅ An IDE (VS Code, Android Studio, or IntelliJ)
- ✅ Android emulator OR physical device (for testing)

### Step 1: Verify Project Structure

Navigate to your project directory:
```bash
cd c:\Users\Administrator\Desktop\assigment_2\assigment2
```

Verify you see these files/folders:
```
├── lib/
├── android/
├── ios/
├── web/
├── pubspec.yaml
├── README_DETAILED.md
├── QUICK_START.md
└── ...
```

### Step 2: Get Dependencies

This downloads all required packages (Get, GetStorage, UUID):

```bash
flutter pub get
```

**What to expect:**
```
Running "flutter pub get" in assigment2...
[X] Get: ^4.6.6
[X] GetStorage: ^2.1.1
[X] UUID: ^4.0.0
Process finished successfully
```

### Step 3: Clean the Project (Recommended)

Remove any cached build files:

```bash
flutter clean
```

Then get dependencies again:

```bash
flutter pub get
```

### Step 4: Check for Errors

Verify no syntax errors in the code:

```bash
flutter analyze
```

**Expected output:**
```
Analyzing assigment2...
No issues found! (X files analyzed in X ms)
```

### Step 5: Run the App

**Option A: Run on connected device/emulator**
```bash
flutter run
```

**Option B: Run on a specific device**
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

**Option C: Run in release mode (faster)**
```bash
flutter run --release
```

### Step 6: Test the App

Once the app launches, you should see:

1. **Splash Screen** (3 seconds)
   - Blue gradient background
   - Loading spinner
   - "Task Manager" title

2. **Home Screen**
   - Empty state message (first time)
   - Filter chips (All, Low, Medium, High)
   - Statistics section (Total: 0, Completed: 0)
   - Floating action button (+)
   - Dark mode toggle in top-right

### Step 7: Test Features

#### Test 1: Add a Task
1. Tap the **+** floating action button
2. Enter title: "Buy Groceries"
3. Enter description: "Milk, bread, eggs"
4. Select priority: "MEDIUM"
5. Tap "Add Task"
6. Verify task appears on home screen

#### Test 2: View Task Details
1. Tap the task you just created
2. Verify all details are shown
3. Edit the title: "Buy Groceries - Urgent"
4. Change priority to "HIGH"
5. Tap "Update Task"
6. Go back and verify changes

#### Test 3: Toggle Task Completion
1. On home screen, check the checkbox on any task
2. Verify task is marked as completed
3. Check statistics - completed count should increase

#### Test 4: Filter by Priority
1. Tap "HIGH" filter chip
2. Verify only high priority tasks show
3. Tap "All Tasks" to see all again
4. Verify task counts update correctly

#### Test 5: Dark Mode
1. Tap the theme icon (☀️/🌙) in AppBar
2. Verify dark theme applied
3. Close and reopen app
4. Verify dark mode persists

#### Test 6: Delete a Task
1. Go to task details
2. Tap the delete icon (🗑️)
3. Confirm deletion
4. Verify task removed from list

### Step 8: Verify Persistence

1. Add a task
2. Toggle dark mode
3. Close the app completely
4. Reopen the app
5. Verify:
   - Task still there (local storage working)
   - Dark mode persisted (theme preference saved)

---

## 🔧 Troubleshooting

### Issue: "flutter: Command not found"

**Solution:** Add Flutter to your PATH:
```bash
# On Windows PowerShell:
$env:Path += ";C:\flutter\bin"
```

### Issue: "No devices detected"

**Solution:** Start Android emulator:
```bash
# List available emulators
emulator -list-avds

# Start emulator
emulator -avd emulator_name

# Or use a physical device connected via USB
```

### Issue: "GetStorage initialization error"

**Solution:** Ensure `GetStorage.init()` is called in main():
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();  // Must be called
  Get.put(TaskController());
  Get.put(ThemeController());
  runApp(const MainApp());
}
```

### Issue: "Null safety error"

**Solution:** Ensure you're on Dart 3.9.2 or later:
```bash
dart --version
```

### Issue: "App crashes on launch"

**Solution:** Run in debug mode with verbose output:
```bash
flutter run -v
```

Check the log for specific errors.

### Issue: "GetStorage not persisting data"

**Solution:** 
1. Verify `await GetStorage.init()` is in main()
2. Verify storage write is called: `storage.write('tasks', data)`
3. Check file permissions on device

### Issue: "Tasks disappearing after close"

**Solution:** Verify `_saveTasksToStorage()` is called after operations:
```dart
void addTask(...) {
  _tasks.add(newTask);
  _applyFilters();
  _saveTasksToStorage();  // Must be called
}
```

---

## 📊 Performance Tips

### Optimize for Speed

```bash
# Run in release mode (much faster)
flutter run --release
```

### Profile App Performance

```bash
# Generate performance report
flutter run --profile
```

### Build Optimized APK

```bash
flutter build apk --release
```

### Build for Multiple Architectures

```bash
flutter build apk --target-platform android-arm,android-arm64
```

---

## 🐛 Debugging Tips

### Enable Debug Logging

Add to main.dart:
```dart
void main() async {
  Get.isDarkMode(); // Just for testing
  // ... rest of code
}
```

### Print Debug Info

In any controller:
```dart
@override
void onInit() {
  super.onInit();
  print('TaskController initialized');
  _loadTasksFromStorage();
  print('Tasks loaded: ${_tasks.length}');
}
```

### View Console Output

Watch the console while running:
```bash
flutter run -v  # Verbose output
```

### Hot Reload vs Hot Restart

```
Hot Reload:    Ctrl + S     (Fast - keeps state)
Hot Restart:   Ctrl + Shift + S  (Full restart - resets state)
```

---

## 📱 Testing on Different Devices

### Test on Android Emulator
```bash
flutter run
```

### Test on iOS Simulator (Mac only)
```bash
flutter run -d all
```

### Test on Physical Device
1. Connect device via USB
2. Enable USB debugging
3. Run:
```bash
flutter devices  # Verify device appears
flutter run -d <device_id>
```

### Test on Web (Desktop Browser)
```bash
flutter run -d chrome
```

---

## 🏗️ Building for Distribution

### Build Android APK

```bash
# Debug APK
flutter build apk

# Release APK (optimized)
flutter build apk --release

# APK with split by architecture
flutter build apk --split-per-abi
```

Location: `build/app/outputs/flutter-apk/app-release.apk`

### Build for Google Play

```bash
# Create key store
keytool -genkey -v -keystore ~/my-key.keystore \
  -alias my-key-alias -keyalg RSA \
  -keysize 2048 -validity 10000

# Build App Bundle
flutter build appbundle

# Location
# build/app/outputs/bundle/release/app-release.aab
```

### Build iOS IPA (Mac only)

```bash
flutter build ios --release
```

---

## ✅ Pre-Deployment Checklist

Before releasing your app:

- [ ] Test all CRUD operations
- [ ] Test filtering works correctly
- [ ] Test dark mode toggle
- [ ] Test data persistence (close and reopen)
- [ ] No console errors
- [ ] Validation works (try empty fields)
- [ ] Delete confirmation appears
- [ ] Navigation smooth
- [ ] App loads under 3 seconds
- [ ] No memory leaks (check with profile mode)

---

## 📈 Next Steps After Running

1. **Explore the Code**
   - Review `TaskController` implementation
   - Understand the GetX pattern
   - Study the routing setup

2. **Make Changes**
   - Add new features using hot reload
   - Test your changes immediately
   - Commit to GitHub

3. **Deploy**
   - Build for your target platform
   - Test on real devices
   - Publish to Play Store or App Store

4. **Iterate**
   - Gather user feedback
   - Add improvements
   - Release new versions

---

## 🎓 Learning Path

**Week 1:** Understand the code structure
- Read ARCHITECTURE.md
- Trace task creation flow
- Understand state management

**Week 2:** Make small modifications
- Change colors in ThemeController
- Add new task properties
- Modify UI layouts

**Week 3:** Add new features
- Add task categories
- Implement due dates
- Add search functionality

**Week 4:** Production ready
- Performance optimization
- Error handling
- Deploy to stores

---

## 🔗 Useful Commands Reference

```bash
# Development
flutter run                    # Run app
flutter run -v                # Verbose output
flutter run --release         # Release mode
flutter run -d chrome         # Run on web

# Project management
flutter pub get               # Get dependencies
flutter pub upgrade           # Upgrade packages
flutter clean                 # Clean build files
flutter analyze               # Check for errors

# Building
flutter build apk             # Build Android APK
flutter build ios             # Build iOS app
flutter build web             # Build web version
flutter build appbundle       # Build Google Play Bundle

# Testing
flutter test                  # Run unit tests
flutter test --coverage       # Generate coverage report

# Debugging
flutter logs                  # View app logs
flutter devices               # List connected devices
flutter emulators             # List emulators
```

---

## 💡 Pro Tips

1. **Use Emulator Snapshot**
   - Save emulator state to start faster next time
   - Emulator > Extended controls > Snapshots

2. **Keep Hot Reload Fast**
   - Avoid changing constructors
   - Avoid changing `main()` function
   - Modify widget trees and properties

3. **Organize Your Imports**
   - Use `dart fix --apply` to fix imports
   - Remove unused imports regularly

4. **Monitor Performance**
   - Use `flutter run --profile`
   - Check frame rendering times
   - Look for jank in animations

5. **Version Control**
   - Commit working versions
   - Create branches for features
   - Push to GitHub frequently

---

**Ready to run your app!** 🚀

If you encounter any issues, refer to the **Troubleshooting** section above or check the detailed documentation files.

Happy coding! 💻
