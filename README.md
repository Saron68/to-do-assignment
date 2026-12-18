# TaskFlow

A beginner-friendly two-screen Todo List application built with Flutter and Dart.

## Features
- Add tasks with a title and optional description.
- Edit existing tasks.
- Mark tasks as completed.
- Delete tasks and restore them using Undo.
- Switch between light and dark themes.
- Navigate between the dashboard and task form.
- Animated task-card size changes.

## Run the project
1. Install Flutter and Visual Studio Code.
2. Open this project folder in VS Code.
3. Open the terminal in VS Code.
4. Run `flutter pub get`.
5. Run `flutter run -d chrome` to launch in Chrome.

## Main files
- `lib/main.dart`: application screens, task model, state management and theme.
- `pubspec.yaml`: project settings and dependencies.

## AI usage disclosure
AI assistance was used to help create the initial project structure, explain Flutter concepts, and troubleshoot implementation issues. The code should be reviewed, tested, and understood by the student before submission. AI assistance is justified as a learning aid; the student is responsible for explaining and demonstrating the final application.

## State management
The project uses the Provider package with `ChangeNotifier`. `TaskProvider` stores the task list and theme mode. When data changes, `notifyListeners()` tells listening widgets to rebuild.
