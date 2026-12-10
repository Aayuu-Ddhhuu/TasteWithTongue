# TasteWithTongue

TasteWithTongue is a Flutter-based recipe discovery application that helps users explore meals, search for recipes, view cooking instructions, and save their favorite meals.

## Features

- **Explore Categories:** Browse meals by food category.
- **Search Meals:** Find meals by name.
- **Meal Details:** View ingredients and cooking instructions.
- **Favorites:** Save and remove favorite meals.

## Optional Features

- **Random Meal:** Discover a random meal using the Surprise Me button.
- **Pull-to-Refresh:** Refresh the meal list by pulling down.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- REST API
- Material UI
- Shared Preferences
- HTTP

## Flutter Version

Flutter 3.50.1 • channel stable

- Dart: 3.14.0
- DevTools: 2.61.0

## API

This application uses [TheMealDB API](https://www.themealdb.com/api.php) to retrieve meal categories, recipes, ingredients, and cooking instructions.

## Getting Started

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android emulator or a physical device

### Installation

1. Clone or download this repository.
2. Open the project folder in VS Code.
3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## Screenshots

### Home Screen

![Home Screen](screenshots/home.png)

### Recipe Details

![Recipe Details](screenshots/recipe_details.png)

### Favorites

![Favorites](screenshots/favorites.png)

## Testing

The project includes automated tests for:

- App startup.
- Meal JSON parsing.
- Category JSON parsing.
- Favorites storage.
- Meal API requests and error handling.

Run all tests using:

```bash
flutter test
```

**Test result:** All 13 automated tests pass.

## Platform Support

- Android
- iOS (requires macOS and Xcode to build)

## Student Information

- **Name:** Dhungana Ayush
- **Student ID:** 2024591151
- **Application Name:** TasteWithTongue

## Author

Developed as a Flutter application project.