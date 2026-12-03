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
    
    // MARK: - Properties
    
    // Store all logged foods
    @Published var foodEntries: [FoodEntry] = []
    
    // Store the user's daily calorie goal
    // nil means the user has not set a goal
    @Published var calorieGoal: Double? = nil
    
    // Track the currently logged-in user
    private var currentUsername = ""
    
    
    // MARK: - Storage Keys
    
    // Create a different storage key for each user
    private var foodEntriesKey: String {
        
        return "foodEntries_\(currentUsername)"
        
    }
    
    // Create a separate calorie goal storage key for each user
    private var calorieGoalKey: String {
        
        return "calorieGoal_\(currentUsername)"
        
    }
    
    
    // MARK: - Food Management
    
    // Add food to the log
    func addFood(_ food: FoodEntry) {
        
        // Append the new food to the array
        foodEntries.append(food)
        
        // Save after adding food
        saveFoodEntries()
        
    }
    
    // Delete a specific food
    func deleteFood(_ id: UUID) {
        
        // Remove the food that matches the selected ID
        foodEntries.removeAll { entry in
            
            entry.id == id
            
        }
        
        // Save after deleting food
        saveFoodEntries()
        
    }
    
    // Update food
    func updateFood(_ updatedFood: FoodEntry) {
        
        // Loop through the indices of the food array
        for index in foodEntries.indices {
            
            // Find the food with the matching ID
            if foodEntries[index].id == updatedFood.id {
                
                // Replace the existing food with the updated food
                foodEntries[index] = updatedFood
                
                // Save the updated entry
                saveFoodEntries()
                
                // Stop searching after finding the matching food
                break
                
            }
            
        }
        
    }
    
    
    // MARK: - Meal Calculations
    
    // Retrieve foods from a specific meal
    func foodsForMeal(_ meal: String) -> [FoodEntry] {
        
        // Return only foods assigned to the selected meal
        return foodEntries.filter { entry in
            
            entry.meal == meal
            
        }
        
    }
    
    // Calculate calories for a specific meal
    func caloriesForMeal(_ meal: String) -> Double {
        
        // Store the combined calories
        var total = 0.0
        
        // Loop through all logged foods
        for entry in foodEntries {
            
            // Only include foods from the selected meal
            if entry.meal == meal {
                
                total += entry.calories
                
            }
            
        }
        
        return total
        
    }
    
    
    // MARK: - Calorie Goal Management
    
    // Update and save the user's calorie goal
    func updateCalorieGoal(_ newGoal: Double) {
        
        // Update the current calorie goal
        calorieGoal = newGoal
        
        // Save the updated goal
        saveCalorieGoal()
        
    }
    
    
    // MARK: - Calorie Goal Persistence
    
    // Save the current user's calorie goal
    func saveCalorieGoal() {
        
        // Do not save if nobody is logged in
        if currentUsername.isEmpty {
            
            return
            
        }
        
        // Check if the user has a calorie goal
        if let goal = calorieGoal {
            
            // Save the calorie goal locally
            UserDefaults.standard.set(goal, forKey: calorieGoalKey)
            
        }
        
    }
    
    // Load the current user's saved calorie goal
    func loadCalorieGoal() {
        
        // Retrieve the saved calorie goal if it exists
        if let savedGoal = UserDefaults.standard.object(
            
            forKey: calorieGoalKey
            
        ) as? Double {
            
            calorieGoal = savedGoal
            
        } else {
            
            // No calorie goal has been saved
            calorieGoal = nil
            
        }
        
    }
    
    
    // MARK: - Food Data Persistence
    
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
        guard let data = UserDefaults.standard.data(
            
            forKey: foodEntriesKey
            
        ) else {
            
            return
            
        }
        
        // Convert JSON data back into FoodEntry objects
        if let savedFoods = try? JSONDecoder().decode(
            
            [FoodEntry].self, from: data
            
        ) {
            
            // Restore the user's saved food entries
            foodEntries = savedFoods
            
        }
        
    }
    
    
    // MARK: - User Account Management
    
    // Change the active user and load their saved data
    func setCurrentUser(_ username: String) {
        
        // Avoid reloading the same user unnecessarily
        if currentUsername == username {
            
            return
            
        }
        
        // Update the currently active username
        currentUsername = username
        
        // Clear the previous user's foods
        foodEntries = []
        
        // Clear the previous user's calorie goal
        calorieGoal = nil
        
        // Load saved data if somebody is logged in
        if !username.isEmpty {
            
            // Load the user's saved food entries
            loadFoodEntries()
            
            // Load the user's saved calorie goal
            loadCalorieGoal()
            
        }
        
    }
    
    
    // MARK: - Nutrition Totals
    
    // Calculate total calories from all logged foods
    var totalCalories: Double {
        
        var total = 0.0
        
        // Add the calories from each food entry
        for entry in foodEntries {
            
            total += entry.calories
            
        }
        
        return total
        
    }
    
    // Calculate total protein from all logged foods
    var totalProtein: Double {
        
        var total = 0.0
        
        // Add the protein from each food entry
        for entry in foodEntries {
            
            total += entry.protein
            
        }
        
        return total
        
    }
    
    // Calculate total carbohydrates from all logged foods
    var totalCarbs: Double {
        
        var total = 0.0
        
        // Add the carbohydrates from each food entry
        for entry in foodEntries {
            
            total += entry.carbs
            
        }
        
        return total
        
    }
    
    // Calculate total fat from all logged foods
    var totalFat: Double {
        
        var total = 0.0
        
        // Add the fat from each food entry
        for entry in foodEntries {
            
            total += entry.fat
            
        }
        
        return total
        
    }
    
}
