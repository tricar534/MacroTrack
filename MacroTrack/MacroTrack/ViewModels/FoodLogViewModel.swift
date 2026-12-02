//
//  FoodLogViewModel.swift
//  MacroTrack
//
//  Created by Tristan carreon on 11/12/26.
//
import Foundation
import Combine

// Manages logged foods and nutritional totals
@MainActor
class FoodLogViewModel: ObservableObject {

    // Store all logged foods
    @Published var foodEntries: [FoodEntry] = []
    
    // Track the currently logged-in user
    private var currentUsername = ""

    // Create a different storage key for each user
    private var foodEntriesKey: String {
        return "foodEntries_\(currentUsername)"
    }

    // Add food to the log
    func addFood(_ food: FoodEntry) {
        foodEntries.append(food)

        // Save after adding food
        saveFoodEntries()
    }

    // Delete a specific food
    func deleteFood(_ id: UUID) {
        foodEntries.removeAll { entry in
            entry.id == id
        }

        // Save after deleting food
        saveFoodEntries()
    }

    // Update food
    func updateFood(_ updatedFood: FoodEntry) {
        for index in foodEntries.indices {
            if foodEntries[index].id == updatedFood.id {
                foodEntries[index] = updatedFood

                // Save the updated entry
                saveFoodEntries()
                break
            }
        }
    }

    // Retrieve foods from a specific meal
    func foodsForMeal(_ meal: String) -> [FoodEntry] {

        return foodEntries.filter { entry in
            entry.meal == meal
        }
    }

    // Calculate calories for a specific meal
    func caloriesForMeal(_ meal: String) -> Double {

        var total = 0.0

        for entry in foodEntries {
            if entry.meal == meal {
                total += entry.calories
            }
        }

        return total
    }
    
    // Save the current user's foods
    func saveFoodEntries() {

        // Do not save if nobody is logged in
        if currentUsername.isEmpty {
            return
        }

        // Convert the food array into JSON data
        if let data = try? JSONEncoder().encode(foodEntries) {

            // Save the data locally for this user
            UserDefaults.standard.set(data, forKey: foodEntriesKey)
        }
    }
    
    // Load saved foods for the current user
    func loadFoodEntries() {

        // Get saved data for this user
        guard let data = UserDefaults.standard.data(forKey: foodEntriesKey) else {
            return
        }

        // Convert JSON data back into FoodEntry objects
        if let savedFoods = try? JSONDecoder().decode([FoodEntry].self, from: data) {
            foodEntries = savedFoods
        }
    }
    
    // Change the active user and load their saved foods
    func setCurrentUser(_ username: String) {

        // Avoid reloading the same user unnecessarily
        if currentUsername == username {
            return
        }

        currentUsername = username

        // Clear the previous user's foods
        foodEntries = []

        // Load saved foods if somebody is logged in
        if !username.isEmpty {
            loadFoodEntries()
        }
    }
    
    // Calculate total daily calories
    var totalCalories: Double {

        var total = 0.0

        for entry in foodEntries {
            total += entry.calories
        }

        return total
    }

    // Calculate total daily protein
    var totalProtein: Double {

        var total = 0.0

        for entry in foodEntries {
            total += entry.protein
        }

        return total
    }

    // Calculate total daily carbohydrates
    var totalCarbs: Double {

        var total = 0.0

        for entry in foodEntries {
            total += entry.carbs
        }

        return total
    }

    // Calculate total daily fat
    var totalFat: Double {

        var total = 0.0

        for entry in foodEntries {
            total += entry.fat
        }

        return total
    }
}
