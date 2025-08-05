# task_ai_app

A modern, responsive task management application built with Flutter. This project demonstrates a robust, scalable architecture featuring offline support and AI-powered task generation.

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-orange?style=for-the-badge&logo=dart)

---

## 📸 Screenshots

Here are some screenshots of the app's user interface.

| Login Screen | Dashboard (Responsive) | Project Details | AI Assistant |
| :---: | :---: | :---: | :---: |
| ![Login Screen](screenshots/Screenshot_20250805_login.png) | ![Dashboard](screenshots/Screenshot_20250805_dashboard.png) | ![Project Details](screenshots/Screenshot_20250805_tasks.png) | ![AI Assistant](screenshots/Screenshot_20250805_aiassist.png) |

## Features

- Create, Read, Update, and Delete projects and tasks.
- Modern & Responsive UI
- Powered by **Isar DB**, all data is stored locally. The app is fully functional without an internet connection.
- Uses **BLoC** for predictable and scalable state management.
- Clean Architecture
- Dependency Injection with GetIt
- AI-Powered Task Generation

## ️ Architecture Explained

This project strictly follows the principles of **Clean Architecture** to ensure the codebase is scalable, testable, and maintainable.

- **Presentation Layer:** Contains all UI-related components (Widgets, Pages) and state management (BLoCs). This layer is responsible for displaying data and capturing user input. It depends only on the Domain layer.

- **Domain Layer:** The core of the application. It contains the business logic, entities (e.g., `Project`, `Task`), and abstract repository contracts (Use Cases). It has **zero dependencies** on any other layer.

- **Data Layer:** Implements the repository contracts defined in the Domain layer. It is responsible for fetching data from data sources (like the local Isar database or a remote API) and mapping it to the domain entities.

lib/
├── core/         # Shared utilities, DI, routing, theme
├── features/     # Each feature is a self-contained module
│   └── auth/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── main.dart     # App entry point

## Setup and Run

Follow these steps to run this project:

1.  **Prerequisites:**
    -   Flutter SDK (version 3.x or higher)
    -   Dart SDK

2.  **Clone the repository:**
    ```bash
    git clone https://github.com/Louisojibe/task_ai_app.git
    cd task_ai_app
    ```

3.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

4.  **Run the code generator:**
    This is required for the Isar database models.
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

5.  **Run the app:**
    ```bash
    flutter run
    ```

---

## AI Assistant: Prompts & Design

The AI Assistant helps you generate tasks from a natural language prompt.

### Sample Prompt (for Mock AI)

The current version uses a mock AI that responds to a specific keyword. Try this prompt:

> "Plan my week with work and wellness tasks."


## Creator Information

- **Phone:** +2348137865388
- **Email:** louisojibe@gmail.com