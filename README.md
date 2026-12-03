# MacroTrack

**Developer:** Tristan Carreon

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

- Displays calories consumed from all currently logged foods.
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
- Displays food names, consumed quantities in grams, calories, and individual protein, carbohydrate, and fat values.
- Uses adaptive colors and compact labels to distinguish macronutrients in both appearance modes.
- Calculates subtotals for each meal and an overall calorie total.
- Calculates protein, carbohydrate, and fat totals.
- Supports swipe-to-delete functionality.
- Uses a shared `FoodLogViewModel` to synchronize the Food Log and Dashboard.
- Automatically saves food entry changes locally.
- Restores previously saved foods when users log back in.

### Weight Tracker

- Displays the user's current weight and personal weight goal.
- Allows users to record new weight measurements and update an existing measurement for the same calendar day.
- Supports historical weight logging using `DatePicker`.
- Prevents users from selecting future measurement dates.
- Validates weight measurements before saving.
- Displays the five most recent weight measurements by default, with Show All and Show Less controls.
- Displays calendar dates without unnecessary timestamps.
- Allows users to delete saved weight measurements.
- Automatically saves and loads weight measurements for each user.

### Progress Tracking and Data Visualization

- Integrates progress tracking directly into the Weight Tracker and Dashboard.
- Uses **Swift Charts** to visualize weight and calorie data.
- Displays weight progress using `LineMark` and `PointMark`.
- Includes numerical annotations for weight measurements and labeled date and weight axes.
- Uses daily date labels in Week view and seven-day spacing in Month view.
- Automatically scales the weight axis to the recorded values without requiring zero.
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
- Provides centralized logout functionality with a fully tappable logout row.

### Per-User Data Persistence

- Uses `UserDefaults`, `JSONEncoder`, and `JSONDecoder` to save and load food and weight entries.
- Stores food logs and weight measurements separately for different usernames.
- Saves personal weight and calorie goals using username-specific storage keys.
- Automatically saves changes when application data is updated.
- Loads the current user's saved data after login.
- Clears the previous user's in-memory data when switching accounts.
- Preserves locally saved data between application sessions.
- Uses the same local persistence approach practiced in CPSC 411 Movie Lab 7.

### Appearance and Usability

- Uses a consistent Emerald Green theme across all seven screens.
- Automatically adapts to the system Light or Dark Mode using `@Environment(\.colorScheme)`.
- Uses adaptive card and text colors, consistent spacing, and styled controls.
- Includes meaningful slide-and-fade transitions between login and the main application.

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
4. Create or update the local `config.xcconfig` file with `USDA_API_KEY = YOUR_API_KEY`. Ensure the project build configuration uses this file and exposes `USDA_API_KEY` through the app Info.plist, as expected by `FoodAPIService`. Do not commit the real key.
5. Select an available iPhone Simulator.
6. Build and run the application using Cmd + R.
7. Register a local account or log in.
8. Open Settings to configure personal weight and calorie goals.
9. Search for foods and add them to the Food Log.
10. Record weight measurements and view progress in the Weight Tracker.

**Note:** The API key is stored locally and is not included in the GitHub repository.

## Screenshots

MacroTrack supports both Light and Dark Mode and automatically adapts to the device's system appearance.

### Login and Registration

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Login Light](Screenshots/Login.png) | ![Login Dark](Screenshots/LoginDark.png) |

### Dashboard

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Dashboard Light](Screenshots/Dashboard.png) | ![Dashboard Dark](Screenshots/DashboardDark.png) |

### Food Search

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Food Search Light](Screenshots/FoodSearch.png) | ![Food Search Dark](Screenshots/FoodSearchDark.png) |

### Food Detail Sheet

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Food Detail Light](Screenshots/DetailSheet.png) | ![Food Detail Dark](Screenshots/DetailSheetDark.png) |

### Food Log

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Food Log Light](Screenshots/FoodLog.png) | ![Food Log Dark](Screenshots/FoodLogDark.png) |

### Weight Tracker

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Weight Tracker Light](Screenshots/WeightTracker.png) | ![Weight Tracker Dark](Screenshots/WeightTrackerDark.png) |

### Settings

| Light Mode | Dark Mode |
|:---:|:---:|
| ![Settings Light](Screenshots/Settings.png) | ![Settings Dark](Screenshots/SettingsDark.png) |

### Interactive Weight Progress

| Weekly Progress | Monthly Progress |
|:---:|:---:|
| ![Weekly Progress](Screenshots/WeightWeek.png) | ![Monthly Progress](Screenshots/WeightMonth.png) |

The weight progress chart supports Week and Month filtering, dynamic weight axis scaling, and automatic updates when weight measurements change.

### USDA Food Search Integration

| Apple Search | Captain Crunch Search |
|:---:|:---:|
| ![Apple Search](Screenshots/FoodSearchApple.png) | ![Captain Crunch Search](Screenshots/FoodSearchCaptainCrunch.png) |

These examples demonstrate MacroTrack's ability to retrieve and display real nutritional information using the USDA FoodData Central API.


## Project Structure

```text
MacroTrack/
├── Models/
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

## Swift Data Structures and Types

| Type | Example | Purpose |
|---|---|---|
| Array | `[FoodEntry]`, `[WeightEntry]`, `[USDAFood]` | Stores collections of application data. |
| Struct | `FoodEntry`, `WeightEntry`, `UserAccount`, `USDAFood` | Represents application data models. |
| Class | ViewModels and `FoodAPIService` | Manages shared state and application logic. |
| Optional | Calorie goal, weight goal, USDA nutrient values | Represents values that may be unavailable. |
| Tuple | `let (data, response) = try await URLSession.shared.data(for: request)` | Receives and separates downloaded data and the network response. |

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

### Sprint 6 — Finalization and Testing

- Finalized the Emerald Green theme and adaptive appearance across seven screens.
- Improved code organization, comments, and MARK sections.
- Removed unused code and imports.
- Added expandable weight history and same-day weight updates.
- Improved chart axis labels, date spacing, and weight axis scaling.
- Added individual food macronutrients to the Food Log.
- Fixed the logout button tappable area.
- Completed systematic manual testing, account separation checks, and relaunch persistence verification.
- Reviewed the official project technical requirements.

## Testing and Verification

Manual functionality testing was performed using the Xcode iPhone Simulator. The following checks passed before the final weight chart refinements:

| Category | Result |
|---|---:|
| Account management | 7/7 |
| USDA API and Food Search | 7/7 |
| Food Logging and Dashboard | 11/11 |
| Weight Tracking and Charts | 10/10 |
| Settings and Personalized Goals | 9/9 |
| Final manual verification | 6/6 |
| **Total** | **50/50** |

Additional manual checks verified independent data across four local accounts, persistence after app relaunch, readable Light and Dark Mode layouts, and successful same-day weight updates after removing legacy duplicate measurements. Weekly and monthly chart formatting and weight change calculations were also checked after the chart refinements.

The logout button hit area and weight chart readability issues were identified during testing, corrected, and retested. Automated XCTest tests were not performed; they are optional under the course project specification. Network failure handling is implemented but was not included in the reported manual test results.

## Known Limitations

- Application data is stored locally rather than synchronized through a cloud database.
- User accounts use local authentication, and passwords are stored without hashing. This is an educational prototype, not production-ready authentication.
- Food entries do not currently store dates, so nutrition totals represent all currently logged foods rather than individual daily records.
- Logged food entries cannot currently be edited directly; users can delete and re-add them.
- USDA food searches require an internet connection and a valid API key.
- Previously saved duplicate weight measurements may require manual removal; new entries update an existing measurement for the same calendar day.
- Weight chart annotations may overlap when measurements are recorded close together.

## Future Improvements

- Add food entry editing and historical daily nutrition tracking.
- Improve local credential storage and explore secure authentication.
- Explore cloud synchronization and additional chart interactions.

## Project Status

**Core Development and Manual Testing Complete — Final Documentation and Presentation Preparation**

MacroTrack supports local registration, login, real USDA food searches, serving-based nutritional calculations, meal logging, personalized goals, daily weight logging, interactive weight progress filtering, calorie comparison charts, and separate persistent data for different local accounts.

The remaining tasks are to finalize screenshots and the architecture diagram, verify the final build, complete the Sprint 6 pull request, and prepare the final presentation and live demonstration.
