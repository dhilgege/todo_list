# Todo List Flutter Implementation Plan

## 1. Project Overview

**Project Name:** todo_list  
**Architecture:** Clean Architecture + BLoC Pattern  
**UI Style:** Modern, Material Design 3  
**Base Color:** Green (#4CAF50 / Green primary)

---

## 2. API Endpoints (Assumed Standard CRUD)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/todos` | Get all todos |
| POST | `/todos` | Create new todo |
| PUT | `/todos/{id}` | Update todo |
| DELETE | `/todos/{id}` | Delete todo |

**Base URL:** `http://localhost:8080/api` (adjust as needed)

---

## 3. Clean Architecture Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   ├── errors/
│   │   └── failures.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── injection/
│       └── injection_container.dart
├── features/
│   └── todo/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── todo_remote_data_source.dart
│       │   ├── models/
│       │   │   └── todo_model.dart
│       │   └── repositories/
│       │       └── todo_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── todo.dart
│       │   ├── repositories/
│       │   │   └── todo_repository.dart
│       │   └── usecases/
│       │       ├── get_all_todos.dart
│       │       ├── add_todo.dart
│       │       ├── update_todo.dart
│       │       └── delete_todo.dart
│       └── presentation/
│           ├── bloc/
│           │   ├── todo_bloc.dart
│           │   ├── todo_event.dart
│           │   └── todo_state.dart
│           ├── pages/
│           │   └── todo_list_page.dart
│           └── widgets/
│               ├── todo_card.dart
│               ├── todo_form_dialog.dart
│               └── loading_widget.dart
├── main.dart
└── app.dart
```

---

## 4. Data Model (Todo)

```dart
class Todo {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? dueDate;
}
```

**JSON Response Example:**
```json
{
  "id": "1",
  "title": "Buy groceries",
  "description": "Milk, eggs, bread",
  "isCompleted": false,
  "createdAt": "2024-01-01T10:00:00Z",
  "dueDate": "2024-01-02T23:59:59Z"
}
```

---

## 5. UI/UX Design

### Color Palette (Green Base)
- **Primary:** Green 500 (#4CAF50)
- **Primary Variant:** Green 700 (#388E3C)
- **Secondary:** Teal Accent (#64FFDA)
- **Background:** White (#FFFFFF)
- **Surface:** Light Gray (#F5F5F5)
- **Error:** Red 500 (#F44336)
- **Text Primary:** Dark Gray (#212121)
- **Text Secondary:** Gray (#757575)

### Screen Layout

#### 1. Todo List Page
- **AppBar:** Green background, title "Todo List", search icon
- **Body:** ListView with TodoCard widgets
- **FAB:** Green floating action button with + icon to add new todo

#### 2. Todo Card Widget
- Rounded corners (12dp)
- Green left border for uncompleted, gray for completed
- Checkbox on left
- Title (bold), Description (subtitle)
- Due date badge if set
- Swipe to delete (red background)
- Tap to edit

#### 3. Todo Form Dialog (Add/Edit)
- Modal bottom sheet or AlertDialog
- Text fields: Title (required), Description (optional), Due Date (optional date picker)
- Toggle: Mark as completed
- Buttons: Cancel, Save

### Modern UI Elements
- Rounded cards with subtle shadows
- Smooth animations on add/delete
- Pull-to-refresh on list
- Loading shimmer effect
- Empty state illustration
- Snackbar for success/error feedback

---

## 6. Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  
  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  
  # Network
  http: ^1.1.0
  
  # Dependency Injection
  get_it: ^7.6.4
  
  # Date Handling
  intl: ^0.18.1
  
  # Local Storage (for caching)
  shared_preferences: ^2.2.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

---

## 7. Implementation Steps

### Step 1: Setup
- [ ] Update pubspec.yaml with dependencies
- [ ] Create core layer (theme, constants, DI)

### Step 2: Domain Layer
- [ ] Create Todo entity
- [ ] Create TodoRepository interface
- [ ] Create use cases (GetAll, Add, Update, Delete)

### Step 3: Data Layer
- [ ] Create TodoModel
- [ ] Create TodoRemoteDataSource (API calls)
- [ ] Implement TodoRepository

### Step 4: Presentation Layer
- [ ] Create BLoC (events, states, bloc)
- [ ] Create UI widgets (TodoCard, FormDialog, LoadingWidget)
- [ ] Create TodoListPage

### Step 5: Integration
- [ ] Setup dependency injection
- [ ] Connect BLoC to UI
- [ ] Handle error states and loading

---

## 8. BLoC Flow

### Events
- `LoadTodos` - Initial load
- `AddTodo(todo)` - Add new todo
- `UpdateTodo(todo)` - Update existing
- `DeleteTodo(id)` - Delete by ID
- `ToggleTodoComplete(id)` - Toggle completion status
- `RefreshTodos` - Pull to refresh

### States
- `TodoInitial` - Initial state
- `TodoLoading` - Loading in progress
- `TodoLoaded(todos)` - Success with data
- `TodoError(message)` - Error occurred
- `TodoActionSuccess(message)` - CRUD action success

---

## 9. Notes

- Adjust API base URL based on actual backend
- Add token authentication if needed
- Consider offline caching with SharedPreferences
- Add unit tests for use cases and BLoC