# Visit Tracking & Questionnaire App

A premium Flutter application for tracking site visits and submitting questionnaires, featuring offline support, geolocation, and a refined UI.

## Features

-   **User Authentication**: Register and Login with email/password (Mock).
-   **Questionnaires**: Dynamic MCQ-based questionnaires.
-   **Geolocation**: Captures GPS coordinates upon submission.
-   **Offline Storage**: Uses Hive to store submissions locally when offline.
-   **Submission History**: View past submissions on the profile screen.
-   **Premium UI**: Eye-catching Navy Blue & Gold theme with animations and validation.

## Tech Stack & Libraries

-   **Flutter & Dart**
-   **State Management**: `get` (GetX) for reactive state and navigation.
-   **Local Database**: `hive` & `hive_flutter` for fast, offline storage.
-   **Location**: `geolocator` for fetching GPS coordinates.
-   **Fonts**: `google_fonts` (Poppins).
-   **Icons**: Material Design Icons.

## Setup & Installation

1.  **Prerequisites**: Ensure you have Flutter installed (`flutter doctor`).
2.  **Clone/Download** the repository.
3.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Run the App**:
    ```bash
    flutter run
    ```

## Architecture

The project follows a **Clean Architecture** inspired structure:
-   **Controllers**: Handle business logic and state (ViewModel).
-   **Services**: Handle data operations (API, Storage).
-   **Models**: Data structures.
-   **Views**: UI components.

## Assumptions & Limitations

-   **Mock API**: Authentication and questionnaire data are simulated via `MockApiService`. No real backend is connected.
-   **Offline-First**: Submissions are stored locally. Sync logic to a real server would be the next step.
-   **Location**: Requires device location permissions. If location fails, it defaults to (0,0) to allow submission.

## Developer Notes

-   **Code Quality**: Optimized for performance and readability.
-   **Theme**: Centralized `ThemeData` in `main.dart` for easy customization.
-   **Validation**: granular `autovalidateMode` for better UX.
