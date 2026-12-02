# MacroTrack

## About

MacroTrack is an iOS nutrition and weight-tracking application developed for **CPSC 411 – Mobile Device Application Programming** at **California State University, Fullerton**.

Built using **Swift and SwiftUI**, MacroTrack helps users monitor their calorie intake, macronutrients (protein, carbohydrates, and fats), and body weight.

The application integrates the **USDA FoodData Central API** to retrieve real nutritional information and allows users to log foods, track daily nutritional totals, and save their data locally.

MacroTrack also includes a user registration and login system, allowing different users to maintain separate saved food logs.

The goal of this project is to provide a simple, user-friendly application that makes tracking nutrition and fitness progress easier.

## Current Features

### User Registration and Login
- Allows users to register and log in using local accounts.
- Validates usernames and passwords.
- Prevents duplicate usernames.
- Saves registered accounts and login status using `@AppStorage`.
- Displays the five main application tabs after successful login.
- Includes animated slide-and-fade transitions for login and logout.
- Provides a Logout button on the Dashboard.

### Dashboard
- Displays actual calories consumed from logged foods.
- Shows a progress bar and remaining calories based on a daily goal of 2,000 calories.
- Changes the progress bar color when the calorie goal is exceeded.
- Displays dynamically calculated protein, carbohydrates, and fat.
- Shows the four most recently logged foods.
- Includes a button to navigate directly to the Food Log.
- Automatically updates when foods are added or deleted.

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
- Automatically saves foods locally when they are added or deleted.
- Restores previously saved foods when users log back in.

### Per-User Data Persistence
- Uses `UserDefaults`, `JSONEncoder`, and `JSONDecoder` to save and load food entries.
- Stores food logs separately for different usernames.
- Automatically saves changes when foods are added, deleted, or updated.
- Loads the current user's saved food entries after login.
- Clears the previous user's in-memory data when switching accounts.
- Preserves food entries after logging out and restarting the application.
- Uses the same local persistence approach practiced in CPSC 411 Movie Lab 7.

### Weight Tracker
- Displays current and goal weight.
- Allows the user to enter a new weight and update the displayed current weight.
- Includes a placeholder for a future weight-history chart.
- Weight entries are not saved between app launches yet.

### Progress Tracker
- Includes a Week/Month selection Picker.
- Displays placeholder summary values for weight change and average calories.
- Includes placeholders for future weight-progress and calorie-history charts.
- Charts and statistics are not yet connected to stored data.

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
8. Search for foods and add them to the Food Log.

**Note:** The API key is stored locally and is not
included in the GitHub repository.

## Screenshots

### Main Application Screens

The following screenshots show MacroTrack's login system, Dashboard, Food Search, Food Detail Sheet, and Food Log.

| Login | Dashboard | Food Search |
|:---:|:---:|:---:|
| ![Login](Screenshots/Login.png) | ![Dashboard](Screenshots/Dashboard.png) | ![Food Search](Screenshots/FoodSearch.png) |

| Food Detail Sheet | Food Log |
|:---:|:---:|
| ![Food Detail Sheet](Screenshots/DetailSheet.png) | ![Food Log](Screenshots/FoodLog.png) |

### Weight and Progress Screens

These screens are still under development.

| Weight Tracker | Progress Tracker |
|:---:|:---:|
| ![Weight Tracker](Screenshots/WeightTracker.png) | ![Progress Tracker](Screenshots/ProgressTracker.png) |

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
│   └── USDAFood.swift
├── Services/
│   └── FoodAPIService.swift
│
├── ViewModels/
│   ├── FoodSearchViewModel.swift
│   └── FoodLogViewModel.swift
│
├── Views/
│   ├── DashboardView.swift
│   ├── FoodDetailSheet.swift
│   ├── FoodSearchView.swift
│   ├── FoodLogView.swift
|   ├── LoginView.swift
│   ├── ProgressScreen.swift
│   └── WeightView.swift
│
├── ContentView.swift
└── MyApp.swift
```

The application uses the **Model-View-ViewModel (MVVM)**
architecture for food searching, food logging,
nutritional calculations, and persistent data management.

- **Models:** Define food information, USDA responses, and logged food entries.
- **Services:** Handle communication with the USDA FoodData Central API.
- **ViewModels:** Manage application data, search results, loading states, and food logging logic.
- **Views:** Display information and allow users to interact with the application.

`ContentView.swift` manages login-state navigation and uses a `TabView`
to display the five main screens.

A shared `FoodLogViewModel` keeps Dashboard, Food Search, and Food Log
synchronized with the active user's saved food entries.

## Technologies

- **Swift** — Programming language.
- **SwiftUI** — User interface, navigation, and state management.
- **Foundation** — Networking, JSON decoding, and data handling.
- **Combine** — Observable application state using `ObservableObject` and `@Published`.
- **USDA FoodData Central API** — Real food and nutritional information.
- **Xcode** — Development environment and iOS Simulator.
- **Git & GitHub** — Version control and project documentation.
- **UserDefaults** — Local storage for accounts and saved food entries.
- **Codable / JSONEncoder / JSONDecoder** — Encoding and decoding data.
- **@AppStorage** — Persistent login status and active username.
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

### Sprint 5 — Weight and Progress Tracking (In Progress)
- Implement persistent weight measurements.
- Display weight history.
- Connect Weight Tracker data to the Progress screen.
- Implement functional progress charts.
- Complete Light/Dark Mode support and final testing.

## Next Steps

1. **Complete Weight Tracker:** Implement saved weight entries and weight history.
2. **Connect Progress Tracker:** Display actual weight and nutrition progress using saved data.
3. **Improve Light/Dark Mode:** Ensure all screens remain readable in both appearances.
4. **Add Profile/Settings Menu:** Provide account information, logout, and appearance preferences.
5. **Improve Food History:** Consider adding dates to support daily food logging.
6. **Final Testing:** Verify persistent storage, navigation, calculations, and application behavior.
7. **Documentation and Presentation:** Update screenshots and prepare the final application demonstration.

## Project Status

**In Development — Sprint 5: Weight and Progress Tracking**

The USDA FoodData Central API integration, Food Detail Sheet, dynamic Food Log, and Dashboard integration are complete and working.

MacroTrack also supports local registration, login, animated screen transitions, and separate persistent food logs for different user accounts.

Per-user persistence has been tested using multiple accounts, and food entries remain saved after restarting the application.

My current priority is implementing the Weight Tracker and connecting it to the Progress Tracker.

Remaining work includes functional progress charts, Light/Dark Mode improvements, and final application testing.