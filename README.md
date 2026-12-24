# Avatar Training ToDo

A Flutter task manager with persistent local storage using Hive.

## Features

- Create, edit, and delete tasks
- Add an optional date and time
- Keep tasks saved locally between app launches
- Open a task by tapping its card

## Project structure

- `lib/core/models` contains the task model and its Hive adapter
- `lib/core/services/hive_service.dart` initializes the single Hive box and provides task storage operations
- `lib/tasks` displays the task list and reusable task cards
- `lib/add_tasks` handles creating and editing tasks

## Run

Install Flutter and Android Studio, then run:

```sh
flutter pub get
flutter run
```

Run the tests with:

```sh
flutter test
```
