# Simple Book Explorer

A Flutter application to explore books using the OpenLibrary API. This app demonstrates a clean architecture using BLoC pattern, Repository pattern, and handles network connectivity changes gracefully.

## Features

- **Book List**: Displays a list of books by subject fetched from the OpenLibrary API.
- **Book Details**: Shows detailed information about a selected book, including:
  - Cover Image
  - Title & Authors
  - Full Description
  - Subject tags
- **Offline Data Handling**:
  - **Network Watcher**: Automatically detects when the internet connection is lost.
  - **Error Handling**: Displays a "No Internet Connection" screen with a "Try Again" button.
  - **Retry Mechanism**: Allows users to retry fetching data once the connection is restored.

## Architecture

The project follows a **Layered Architecture** with **BLoC (Business Logic Component)** for state management.

### Layers

1.  **Presentation Layer**:
    - **Screens**: `BookListScreen`, `BookDetailScreen`
    - **Widgets**: `ErrorView`
    - **State Management**: `flutter_bloc` (`BookBloc`, `BookEvent`, `BookState`)
2.  **Domain/Business Logic Layer**:
    - **Bloc**: Manages the state of the application (`BookBloc`). It handles events like `FetchBooks`, `FetchBookDetail`, and `NetworkChanged`.
3.  **Data Layer**:
    - **Repositories**: `BookRepository` - acts as a mediator between the BLoC and the data provider.
    - **Providers**: `BookApiProvider` - handles HTTP requests to the OpenLibrary API.
    - **Models**: `Book`, `BookDetail` - data classes representing the API response.
4.  **Core**:
    - **Network**: `NetworkHelper` - monitors connectivity using `connectivity_plus`.

## Project Structure

```
lib/
├── business_logic/
│   └── bloc/           # BLoC, Events, States
├── core/
│   └── network/        # NetworkHelper
├── data/
│   ├── models/         # Data models (Book, BookDetail)
│   ├── providers/      # API providers
│   └── repositories/   # Repositories
├── presentation/
│   ├── screens/        # UI Screens
│   └── widgets/        # Reusable widgets
└── main.dart           # Entry point
```

## Setup & Running

1.  **Prerequisites**: Ensure you have Flutter SDK installed (version >= 3.10.4).
2.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd simple_book_explorer
    ```
3.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Run the App**:
    ```bash
    flutter run
    ```

## API Used

- **OpenLibrary Subjects API**: `https://openlibrary.org/subjects/love.json?limit=10`
- **OpenLibrary Works API**: `https://openlibrary.org/works/{key}.json`
- **OpenLibrary Covers**: `https://covers.openlibrary.org/b/id/{id}-L.jpg`

## Key Libraries

- `flutter_bloc`: State management.
- `http`: API requests.
- `connectivity_plus`: Network connectivity monitoring.
- `cached_network_image`: Efficient image loading and caching.
- `equatable`: Value equality for BLoC states and events.

## Demo Video

![Demo Video] : `https://drive.google.com/file/d/1TR08aOzXF1W0RLU_Ir8FI3Tpg57UY-um/view?usp=sharing`
