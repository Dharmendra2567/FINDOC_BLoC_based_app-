
# Flutter Image Fetcher App (with BLoC)

A Flutter mobile application that demonstrates authentication, image fetching, and display using the **BLoC (Business Logic Component)** pattern.  
This app features a structured architecture for scalability, separating concerns into `core`, `data`, `logic`, and `presentation` layers.

---

## 📱 Features

- **User Authentication** (Login with validation)
- **State Management** with BLoC
- **Image Fetching** from API (with error handling for failed requests)
- **Responsive UI** with proper padding and spacing
- **Reusable Widgets** (`CustomTextField`, `ImageCard`)
- **Clean Architecture** for scalability and maintainability

---

## 📂 Project Structure

```

lib/
├─ main.dart
├─ core/
│   ├─ constants.dart
│   └─ validators.dart
├─ data/
│   ├─ models/
│   │   ├─ image\_model.dart
│   ├─ repositories/
│   │   ├─ auth\_repository.dart
│   │   ├─ image\_repository.dart
├─ logic/
│   ├─ login/
│   │   ├─ login\_bloc.dart
│   │   ├─ login\_event.dart
│   │   └─ login\_state.dart
│   ├─ image/
│   │   ├─ image\_bloc.dart
│   │   ├─ image\_event.dart
│   │   └─ image\_state.dart
├─ presentation/
│   ├─ login\_screen.dart
│   ├─ home\_screen.dart
│   ├─ widgets/
│   │   ├─ custom\_text\_field.dart
│   │   ├─ image\_card.dart

````

---

## ⚙️ Installation & Setup

**Prerequisites**
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (latest stable version)
- Dart SDK (comes with Flutter)
- Android Studio / VS Code with Flutter extension
- Android Emulator or Physical Device

---

**Steps to Run**
1. **Clone the repository**
   ```bash
   git clone https://github.com/Dharmendra2567/FINDOC_BLoC_based_app-
   cd FINDOC_BLoC_based_app-
   ```

2. **Get dependencies**

   ```bash
   flutter pub get
   ```
3. **Run the app**

   ```bash
   flutter run
   ```

---

## 🖼 Screenshots

### Login Screen

![Login Screen](screenshots/login.jpg)

### Home Screen

![Home Screen](screenshots/home.jpg)

---

## 🛠 Tech Stack

* **Flutter** (UI Framework)
* **Dart** (Programming Language)
* **BLoC** (State Management)
* **HTTP** (API calls)
* **Clean Architecture** principles

---

## 📂 Folder Details

* **core/** – Constants and utility validators
* **data/** – Models and Repositories for API/data handling
* **logic/** – BLoC classes for business logic
* **presentation/** – UI screens and reusable widgets

---

## 🚀 Future Enhancements

* Add user registration screen
* Integrate API for authentication
* Implement image search feature
* Add offline caching for images
* Improve error handling and retry logic

---

## 📜 License

This project is licensed under the MIT License.


