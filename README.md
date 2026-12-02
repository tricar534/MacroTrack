# MacroTrack

## About

MacroTrack is an iOS nutrition and weight-tracking application developed for **CPSC 411 – Mobile Device Application Programming** at **California State University, Fullerton**.

Built using **Swift and SwiftUI**, MacroTrack helps users monitor their calorie intake, macronutrients (protein, carbohydrates, and fats), body weight, and personal fitness goals.

The application integrates the **USDA FoodData Central API** to retrieve real nutritional information and allows users to log foods, track nutritional totals, and save their data locally.

MacroTrack also includes a user registration and login system, allowing different users to maintain separate food logs, weight measurements, and personalized goals.

The goal of this project is to provide a simple, user-friendly application that makes tracking nutrition and fitness progress easier.

## Current Features

### User Registration and Login

- Allows users to register and log in using local accounts.
- Validates usernames and passwords.
- Prevents duplicate usernames.
- Saves registered accounts and login status using `@AppStorage`.
- Displays the five main application tabs after successful login.
- Includes animated slide-and-fade transitions for login and logout.
- Automatically returns users to the Dashboard after login.
- Provides logout functionality through Settings.

### Dashboard

- Displays actual calories consumed from logged foods.
- Displays the user's personalized calorie goal.
- Shows a progress bar and calculates remaining calories.
- Changes the progress bar color when the calorie goal is exceeded.
- Displays dynamically calculated protein, carbohydrates, and fat.
- Includes a calorie comparison bar chart for each meal.
- Shows the four most recently logged foods.
- Includes a button to navigate directly to the Food Log.
- Displays an appropriate message when no calorie goal has been set.
- Automatically updates when food entries or calorie goals change.

### Food Search

- Integrates the **USDA FoodData Central API** to retrieve real food information.
- Allows users to search for foods by name.
- Displays matching food results with calories, protein, carbohydrates, and fat.
- Uses `URLSession` and HTTP GET requests to retrieve API data.
- Uses `JSONDecoder` to convert JSON responses into Swift food models.
- Includes loading indicators, error handling, and empty-result messages.
- Uses the MVVM architecture to separate API requests, search logic, and the user interface.
- Successfully tested using searches such as Apple and Captain Crunch.

### Food Detail Sheet

- Opens a detail sheet when a food is selected from search results.
- Displays nutritional information for the selected food.
- Allows users to select a serving quantity.
- Uses USDA serving information when available, with a 100-gram reference portion as a fallback.
- Allows users to select Breakfast, Lunch, Dinner, or Snacks.
- Calculates nutritional information based on the selected amount.
- Adds the selected food directly to the Food Log.

### Food Log

- Organizes actual logged foods into Breakfast, Lunch, Dinner, and Snacks.
- Displays food names, consumed quantities in grams, and calories.
- Calculates subtotals for each meal and an overall calorie total.
- Calculates protein, carbohydrate, and fat totals.
- Supports swipe-to-delete functionality.
- Uses a shared `FoodLogViewModel` to synchronize the Food Log and Dashboard.
- Automatically saves food entry changes locally.
- Restores previously saved foods when users log back in.

### Weight Tracker

- Displays the user's current weight and personal weight goal.
- Allows users to record new weight measurements.
- Supports historical weight logging using `DatePicker`.
- Prevents users from selecting future measurement dates.
- Validates weight measurements before saving.
- Displays the five most recent weight measurements.
- Allows users to delete saved weight measurements.
- Automatically saves and loads weight measurements for each user.

### Progress Tracking and Data Visualization

- Integrates progress tracking directly into the Weight Tracker and Dashboard.
- Uses **Swift Charts** to visualize weight and calorie data.
- Displays weight progress using `LineMark` and `PointMark`.
- Includes numerical annotations for weight measurements.
- Provides Week (7-day) and Month (30-day) filtering for weight progress.
- Calculates weight gained or lost during the selected period.
- Displays calorie totals by meal using `BarMark`.
- Automatically updates charts when the underlying data changes.
- Handles empty weight chart data and insufficient measurements.

### Settings

- Displays the current user's username.
- Allows users to configure and update their personal weight goal.
- Allows users to configure and update their daily calorie goal.
- Validates goal inputs before saving.
- Automatically saves personalized goals for each account.
- Synchronizes updated goals with Dashboard and Weight Tracker.
- Provides centralized logout functionality.

### Per-User Data Persistence

- Uses `UserDefaults`, `JSONEncoder`, and `JSONDecoder` to save and load food and weight entries.
- Stores food logs and weight measurements separately for different usernames.
- Saves personal weight and calorie goals using username-specific storage keys.
- Automatically saves changes when application data is updated.
- Loads the current user's saved data after login.
- Clears the previous user's in-memory data when switching accounts.
- Preserves locally saved data between application sessions.
- Uses the same local persistence approach practiced in CPSC 411 Movie Lab 7.

## USDA API Integration

MacroTrack uses the **USDA FoodData Central API** to retrieve nutritional information.

The application sends HTTP GET requests using `URLSession` and processes the returned JSON using `JSONDecoder`.

**API Endpoint:**

`https://api.nal.usda.gov/fdc/v1/foods/search`

**Request Method:** GET

The API returns matching foods with nutritional information, including calories, protein, carbohydrates, and fat.

The API key is configured locally using an Xcode configuration file and is not intended to be included in the public GitHub repository.

## How to Run

1. Clone or download the MacroTrack repository.
2. Open the project in Xcode.
3. Obtain a free API key from USDA FoodData Central.
4. Configure the API key using the local `config.xcconfig` file.
5. Select an available iPhone Simulator.
6. Build and run the application using Cmd + R.
7. Register a local account or log in.
8. Open Settings to configure personal weight and calorie goals.
9. Search for foods and add them to the Food Log.
10. Record weight measurements and view progress in the Weight Tracker.

**Note:** The API key is stored locally and is not included in the GitHub repository.

## Screenshots

### Main Application Screens

The following screenshots show MacroTrack's login system, Dashboard, Food Search, Food Detail Sheet, and Food Log.

| Login | Dashboard | Food Search |
|:---:|:---:|:---:|
| ![Login](Screenshots/Login.png) | ![Dashboard](Screenshots/Dashboard.png) | ![Food Search](Screenshots/FoodSearch.png) |

| Food Detail Sheet | Food Log |
|:---:|:---:|
| ![Food Detail Sheet](Screenshots/DetailSheet.png) | ![Food Log](Screenshots/FoodLog.png) |

### Weight Tracking and Settings

The Weight Tracker combines weight logging, historical measurements, and progress visualization. Settings allows users to manage their personal goals and account preferences.

| Weight Tracker | Settings |
|:---:|:---:|
| ![Weight Tracker](Screenshots/WeightTracker.png) | ![Settings](Screenshots/Settings.png) |

### USDA Food Search Integration

The following screenshots demonstrate successful searches using the USDA FoodData Central API.

| Apple Search | Captain Crunch Search |
|:---:|:---:|
| ![Apple Search](Screenshots/FoodSearchApple.png) | ![Captain Crunch Search](Screenshots/FoodSearchCaptainCrunch.png) |

These examples demonstrate that MacroTrack can retrieve and display real nutritional information from different food searches.

## Project Structure

```text
MacroTrack/
├── Models/
│   ├── Food.swift
│   ├── FoodEntry.swift
│   ├── UserAccount.swift
│   ├── USDAFood.swift
│   └── WeightEntry.swift
│
├── Services/
│   └── FoodAPIService.swift
│
├── ViewModels/
│   ├── FoodSearchViewModel.swift
│   ├── FoodLogViewModel.swift
│   └── WeightViewModel.swift
│
├── Views/
│   ├── DashboardView.swift
│   ├── FoodDetailSheet.swift
│   ├── FoodSearchView.swift
│   ├── FoodLogView.swift
│   ├── LoginView.swift
│   ├── ProgressScreen.swift
│   ├── SettingsView.swift
│   └── WeightView.swift
│
├── ContentView.swift
└── MyApp.swift
```

## Application Architecture

The application uses the **Model-View-ViewModel (MVVM)** architecture for food searching, food logging, nutritional calculations, weight tracking, personalized goals, and persistent data management.

- **Models:** Define food information, USDA responses, user accounts, food entries, and weight measurements.
- **Services:** Handle communication with the USDA FoodData Central API.
- **ViewModels:** Manage application data, calculations, search results, user goals, and local persistence.
- **Views:** Display information and allow users to interact with the application.

### Shared ViewModels

`ContentView.swift` acts as the parent view that manages login-state navigation, shared application state, and the five main application tabs.

ContentView owns the shared `FoodLogViewModel` and `WeightViewModel` using `@StateObject`.

These ViewModels are passed to child views using `@ObservedObject`, allowing multiple screens to remain synchronized.

- `FoodLogViewModel` manages food entries, nutritional calculations, calorie goals, and food persistence.
- `WeightViewModel` manages weight measurements, weight goals, progress calculations, and weight persistence.
- `FoodSearchViewModel` manages food searches, API results,
  loading states, and search error handling.

### Architecture Diagram

![MacroTrack Application Architecture](Screenshots/Architecture.png)

This architecture allows changes made in one screen to automatically update other screens that observe the same ViewModel.

## Technologies

- **Swift** — Programming language.
- **SwiftUI** — User interface, navigation, and state management.
- **Swift Charts** — Weight progress and calorie comparison charts.
- **Foundation** — Networking, JSON decoding, date calculations, and data handling.
- **Combine** — Observable application state using `ObservableObject` and `@Published`.
- **USDA FoodData Central API** — Real food and nutritional information.
- **Xcode** — Development environment and iOS Simulator.
- **Git & GitHub** — Version control and project documentation.
- **UserDefaults** — Local storage for accounts, food entries, weight measurements, and personalized goals.
- **Codable / JSONEncoder / JSONDecoder** — Encoding and decoding data.
- **@AppStorage** — Persistent login status and active username.
- **@StateObject / @ObservedObject** — Shared ViewModel management.
- **@State / @Binding** — Local and shared interface state.
- **SwiftUI Animations** — Animated transitions between login and the main application.

## Development Progress

### Sprint 1 — Initial Application Setup (Completed)

- Created the five main SwiftUI screens.
- Implemented TabView navigation.
- Built initial layouts using sample data.
- Added basic weight input and progress placeholders.

### Sprint 2 — USDA API Integration (Completed)

- Tested the Open Food Facts API.
- Researched and selected USDA FoodData Central.
- Configured the USDA API connection.
- Created USDA food models.
- Implemented the API service and Food Search ViewModel.
- Connected Food Search to real API results.
- Successfully tested dynamic searches in the iOS Simulator.

### Sprint 3 — Food Logging and Meal Management (Completed)

- Created `FoodEntry.swift` to represent individual logged foods.
- Created `FoodLogViewModel.swift` to manage food entries and nutritional totals.
- Implemented functions for adding, updating, deleting, and filtering foods.
- Implemented calorie and macronutrient calculations.
- Established the foundation for dynamic food logging.

### Sprint 4 — Food Log Integration and User Persistence (Completed)

- Implemented the Food Detail Sheet.
- Connected USDA Food Search to the Food Log.
- Added serving quantity and meal selection.
- Replaced sample Food Log entries with actual logged foods.
- Implemented meal subtotals and swipe-to-delete functionality.
- Connected Food Log and Dashboard using a shared ViewModel.
- Added dynamic calories, macronutrients, and recent foods to Dashboard.
- Created `UserAccount.swift` and `LoginView.swift`.
- Implemented local registration and login.
- Added animated slide transitions for login and logout.
- Added per-user Food Log persistence using `UserDefaults` and JSON.
- Tested separate food logs using two different accounts.
- Verified saved food entries remained after restarting the application.

### Sprint 5 Part 1 — Weight Tracking and Persistence (Completed)

- Created the WeightEntry data model.
- Implemented WeightViewModel to manage weight measurements.
- Added current weight and personal weight goal functionality.
- Implemented per-user weight measurement persistence.
- Implemented persistent weight goals.
- Added recent weight history.
- Added weight measurement deletion.
- Improved weight input validation.
- Connected WeightViewModel through ContentView.
- Improved login and registration button behavior.

### Sprint 5 Part 2 — Progress Tracking and Personalized Goals (Completed)

- Created SettingsView for account and goal management.
- Relocated logout functionality from Dashboard to Settings.
- Moved weight goal editing to Settings.
- Improved navigation behavior after login.
- Combined Weight Tracker and Progress functionality.
- Implemented historical weight logging using DatePicker.
- Added weight progress charts using Swift Charts.
- Implemented Week and Month filtering.
- Added weight gain and loss calculations.
- Implemented calorie comparison charts on Dashboard.
- Added customizable calorie goals.
- Implemented per-user calorie goal persistence.
- Replaced the hardcoded Dashboard calorie goal.
- Added dynamic remaining and excess calorie calculations.
- Improved UI consistency and code readability using MARK sections.

### Sprint 6 — Finalization and Testing (Upcoming)

- Improve Light and Dark Mode compatibility.
- Perform final functionality and persistence testing.
- Review input validation and empty states.
- Improve application-wide UI consistency.
- Organize and clean up Swift source files.
- Review unused files and imports.
- Update final application screenshots.
- Complete project documentation.
- Prepare the final application demonstration and submission.

## Known Limitations

- Application data is stored locally rather than synchronized through a cloud database.
- User accounts are local to the application and do not use a remote authentication service.
- Food entries do not currently store dates, so nutritional totals represent all currently logged foods rather than individual daily records.
- USDA food searches require an internet connection and a valid API key.
- Weight chart annotations may overlap when measurements are recorded close together.
- Dark Mode compatibility and final regression testing are still being completed.

## Next Steps

1. **Improve Light/Dark Mode:** Ensure all screens remain readable in both appearances.
2. **Code Cleanup:** Improve code organization and remove unused code.
3. **Final Testing:** Verify persistent storage, navigation, calculations, and application behavior.
4. **UI Improvements:** Review spacing, colors, and visual consistency.
5. **Documentation:** Update application screenshots and finalize project documentation.
6. **Final Submission:** Review project requirements and prepare the application demonstration.

## Project Status

**Feature Development Complete — Entering Sprint 6: Finalization and Testing**  

The USDA FoodData Central API integration, Food Detail Sheet, dynamic Food Log, Dashboard, Weight Tracker, and Settings functionality have been implemented.

MacroTrack supports local registration, login, personalized weight and calorie goals, historical weight logging, progress visualization, and separate persistent data for different user accounts.

The remaining work focuses on Light and Dark Mode improvements, code cleanup, final functionality testing, documentation, and final project submission.
