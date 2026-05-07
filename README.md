# Elite Notes - Flutter GetX Firebase App

A production-quality Flutter Notes application built with **GetX Architecture**, **Firebase Authentication**, and **Cloud Firestore**.

## 🚀 Features

- **Authentication**: Email/Password Sign Up & Login.
- **Persistent Session**: User remains logged in after app restart.
- **CRUD Operations**: Create, Read, Update, and Delete notes.
- **Real-time Search**: Search notes by title with instant filtering.
- **Security**: Firestore rules ensure users only access their own notes.
- **Modern UI**: Clean, responsive design with premium aesthetics (Google Fonts, Gradients).
- **Architecture**: Follows Get CLI structure (Bindings, Controllers, Views, Services, Routes, Models).

## 🛠️ Tech Stack

- **Flutter**: UI Framework
- **Firebase Auth**: User management
- **Cloud Firestore**: Database
- **GetX**: State management, Dependency Injection, and Routing
- **Google Fonts**: Premium typography
- **Intl**: Date formatting

## 📁 Project Structure (Get CLI)

```text
lib/
├── app/
│   ├── data/
│   │   ├── models/        # Data models (NoteModel)
│   │   └── services/      # Global services (Auth, Firestore)
│   ├── modules/
│   │   ├── splash/        # Splash screen logic & view
│   │   ├── auth/          # Login & Signup screens
│   │   ├── home/          # Notes list & search
│   │   └── note/          # Add/Edit note screen
│   ├── routes/            # Route definitions & pages
│   └── widgets/           # Reusable widgets
└── main.dart              # App entry point & initialization
```

## ⚙️ Firebase Setup Instructions

1.  **Create a Firebase Project**: Go to [Firebase Console](https://console.firebase.google.com/).
2.  **Add Android/iOS App**: Register your app with the package name (check `pubspec.yaml`).
3.  **Authentication**: Enable **Email/Password** sign-in method.
4.  **Firestore**: Create a Database in **Production Mode**.
5.  **Firestore Security Rules**: Use the following rules in the "Rules" tab:

    ```javascript
    rules_version = '2';
    service cloud.firestore {
      match /databases/{database}/documents {
        match /notes/{noteId} {
          allow create: if request.auth != null 
                        && request.resource.data.user_id == request.auth.uid;
          
          allow read, update, delete: if request.auth != null 
                                      && resource.data.user_id == request.auth.uid;
        }
      }
    }
    ```

6.  **Configure FlutterFire**:
    Run the following commands in your terminal:
    ```bash
    dart pub global activate flutterfire_cli
    flutterfire configure
    ```
    This will generate `lib/firebase_options.dart`.

## 📦 Running the App

### Get Dependencies
```bash
flutter pub get
```

### Run on Device
```bash
flutter run
```

### Build APK (Production)
```bash
flutter build apk --release
```

## 🛠️ Get CLI Useful Commands

If you have `get_cli` installed, you can use these to expand the app:
-   **Create Module**: `get create page:module_name`
-   **Create Controller**: `get create controller:name on module_name`
-   **Create Binding**: `get create binding:name on module_name`

---
Developed with ❤️ by Antigravity
