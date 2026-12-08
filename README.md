# ChatApp

A cross-platform real-time messaging application built with Flutter and Firebase.

ChatApp supports email/password authentication, real-time private conversations, user discovery, user blocking, message reporting, and configurable light and dark themes.

## Features

- Email and password authentication
- Firebase session and authentication state management
- Real-time user discovery
- Real-time one-to-one messaging
- Stable two-user chat rooms
- Block and unblock users
- Report inappropriate messages
- Light and dark theme support
- Responsive Material UI
- Android, iOS, web, Windows, macOS, and Linux project support

## Technology Stack

| Category | Technology |
| --- | --- |
| Application framework | Flutter |
| Language | Dart |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| State management | Provider |
| UI components | Material UI and Cupertino UI |
| Platforms | Android, iOS, Web, Windows, macOS, Linux |

## Project Structure

```text
lib/
├── components/          # Reusable interface widgets
├── models/              # Application data models
├── pages/               # Login, registration, chat, and settings screens
├── Services/
│   ├── auth/            # Authentication and authentication routing
│   └── chat/            # Messaging, reporting, and blocking services
├── themes/              # Theme definitions and provider
├── firebase_options.dart
└── main.dart
```

## Architecture

- `AuthGate` listens to Firebase authentication state and routes users to the login or home experience.
- `AuthServices` handles registration, login, logout, and user profile synchronization.
- `ChatService` manages user streams, chat rooms, messages, reports, and blocked users.
- Firestore snapshot streams provide real-time application updates.
- A sorted pair of user IDs creates a unique and consistent chat-room identifier.
- `Provider` maintains application theme state across the widget tree.

## Firestore Data Model

```text
Users/
└── {uid}
    ├── uid
    ├── email
    └── BlockedUsers/
        └── {blockedUserId}

chat_room/
└── {sortedUserId1}_{sortedUserId2}/
    └── message/
        └── {messageId}
            ├── senderId
            ├── senderEmail
            ├── receiverId
            ├── message
            └── timestamp

Reports/
└── {reportId}
    ├── reportedBy
    ├── messageId
    ├── messageOwnerId
    └── timestamp
```

## Prerequisites

Before running the project, install:

- Flutter SDK
- Dart SDK
- Android Studio, Xcode, or a supported browser environment
- A Firebase project
- Firebase CLI
- FlutterFire CLI

Verify the local Flutter environment:

```bash
flutter doctor
flutter --version
```

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/mm6-devops/chatapp.git
cd chatapp
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Install the FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 4. Configure Firebase

```bash
firebase login
flutterfire configure
```

Select or create a Firebase project and choose the platforms that the application should support.

### 5. Enable authentication

In the Firebase Console:

```text
Authentication
  -> Sign-in method
  -> Email/Password
  -> Enable
```

### 6. Create Cloud Firestore

Create a Cloud Firestore database in the Firebase Console. Select a region and configure an initial set of security rules before allowing public access.

## Running the Application

List available devices:

```bash
flutter devices
```

Run on a connected device or emulator:

```bash
flutter run
```

Run on a specific device:

```bash
flutter run -d <device-id>
```

Run in Chrome:

```bash
flutter run -d chrome
```

## Testing and Quality Checks

Run the widget test suite:

```bash
flutter test
```

Run the static analyzer:

```bash
flutter analyze
```

Format the source code:

```bash
dart format lib test
```

## Firebase Configuration

The existing Firebase configuration is stored in:

- `lib/firebase_options.dart`
- `android/app/google-services.json`
- `firebase.json`

To generate configuration for another Firebase project:

```bash
flutterfire configure --project=<your-project-id>
```

Do not add service-account private keys or production secrets to the repository.

## Security Considerations

Before production deployment:

- Add restrictive Firestore security rules.
- Verify authentication on every protected database operation.
- Prevent users from modifying or deleting another user's messages.
- Restrict reads and writes to report and blocked-user collections.
- Validate message length and content.
- Implement rate limiting and abuse detection.
- Review Firebase indexes and query permissions.
- Add server-side moderation where reporting is enabled.

## Recommended Production Improvements

- Push notifications
- Image and file sharing
- Typing indicators
- Read receipts
- Online presence
- Message deletion
- Conversation pagination
- End-to-end encryption
- Cloud Functions moderation
- Automated unit and integration tests
- Continuous integration and deployment
- Improved validation and error reporting

## Version

- Application version: `1.0.0+1`

## Contributing

1. Create a feature branch.
2. Follow the existing project structure and naming conventions.
3. Format changed Dart files.
4. Run `flutter analyze` and `flutter test`.
5. Submit a pull request with a clear description and test evidence.

## License

Add the license that applies to this project, such as MIT, Apache-2.0, or a proprietary license.
