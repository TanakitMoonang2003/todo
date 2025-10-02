# Todo App - Flutter

A beautiful and intuitive Todo App built with Flutter, featuring user authentication, task management, and a modern UI design.

## Features

- 🔐 **User Authentication**
  - Sign up and sign in
  - Secure token-based authentication
  - Profile management

- 📝 **Task Management**
  - Create, edit, and delete tasks
  - Categorize tasks (Work, Study, Personal)
  - Set reminders for tasks
  - Mark tasks as complete/incomplete

- 🎨 **Modern UI**
  - Beautiful gradient design
  - Intuitive navigation
  - Responsive layout
  - Smooth animations

- 🔄 **State Management**
  - Provider pattern for state management
  - Persistent local storage
  - Real-time UI updates

## Screenshots

The app features a beautiful purple gradient design with:
- Login/Signup screens with modern card-based layout
- Home screen with task overview and statistics
- Task management screen with add/edit modals
- Settings screen with profile management

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Backend API server (Node.js/Express with MongoDB)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd todo-app-flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API endpoints**
   
   Update the API base URLs in the service files:
   
   ```dart
   // lib/services/auth_service.dart
   static const String baseUrl = 'http://your-backend-url.com/api/auth';
   
   // lib/services/task_service.dart
   static const String baseUrl = 'http://your-backend-url.com/api/tasks';
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Backend Setup

This Flutter app is designed to work with the original Nuxt.js backend. Make sure your backend server is running and accessible.

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   └── task.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   └── task_provider.dart
├── services/                 # API services
│   ├── auth_service.dart
│   └── task_service.dart
├── screens/                  # UI screens
│   ├── auth/
│   │   ├── signin_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── todo/
│   │   └── todo_screen.dart
│   ├── settings/
│   │   └── settings_screen.dart
│   └── widgets/              # Reusable widgets
│       ├── task_card.dart
│       ├── add_task_modal.dart
│       └── edit_task_modal.dart
```

## Key Features Implementation

### Authentication Flow
- Secure JWT token-based authentication
- Automatic token refresh
- Persistent login state
- Profile management

### Task Management
- CRUD operations for tasks
- Category-based organization
- Reminder functionality
- Completion tracking

### State Management
- Provider pattern for clean architecture
- Reactive UI updates
- Error handling and loading states

### UI/UX Design
- Material Design principles
- Consistent color scheme
- Smooth transitions
- Intuitive navigation

## Dependencies

- `provider` - State management
- `http` - HTTP client for API calls
- `shared_preferences` - Local storage
- `intl` - Date/time formatting
- `go_router` - Navigation
- `flutter_svg` - SVG support

## Configuration

### Environment Variables

Create a `.env` file in your backend project:

```
MONGODB_URI=mongodb://localhost:27017/todoapp
JWT_SECRET=your-secret-key
PORT=3000
```

### API Endpoints

The app expects the following API endpoints:

**Authentication:**
- `POST /api/auth/signin` - User login
- `POST /api/auth/signup` - User registration
- `GET /api/auth/me` - Get current user
- `PUT /api/auth/update` - Update profile
- `POST /api/auth/upload-avatar` - Upload avatar

**Tasks:**
- `GET /api/tasks` - Get user tasks
- `POST /api/tasks` - Create new task
- `PUT /api/tasks/:id` - Update task
- `DELETE /api/tasks/:id` - Delete task

## Building for Production

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.

## Support

If you encounter any issues or have questions, please open an issue in the repository.

---

**Note:** This Flutter app is a complete conversion of the original Nuxt.js Todo App, maintaining all functionality while providing a native mobile experience.