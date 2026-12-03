//
//  WeightViewModel.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//
import Foundation
import Combine

// Manages recorded weights and weight goals
@MainActor
class WeightViewModel: ObservableObject {
    
    // MARK: - Properties
    
    // Store all recorded weight measurements
    @Published var weightEntries: [WeightEntry] = []
    
    // Store the user's goal weight
    // nil means the user has not set a goal yet
    @Published var goalWeight: Double? = nil
    
    // Track the currently logged-in user
    private var currentUsername = ""
    
    
    // MARK: - Storage Keys
    
    // Create a separate storage key for each user's weight history
    private var weightEntriesKey: String {
        
        return "weightEntries_\(currentUsername)"
        
    }
    
    // Create a separate goal weight storage key for each user
    private var goalWeightKey: String {
        
        return "goalWeight_\(currentUsername)"
        
    }
    
    
    // MARK: - Current Weight
    
    // Get the most recently recorded weight
    var currentWeight: Double? {
        
        return weightEntries.last?.weight
        
    }
    
    
    // MARK: - Weight Management
    
    // Add or update a weight measurement
    func addWeight(_ weight: Double, date: Date) {
        
        // Check if a measurement already exists for the selected day
        for index in weightEntries.indices {
            
            if Calendar.current.isDate(weightEntries[index].date, inSameDayAs: date) {
                
                // Update the existing weight
                weightEntries[index].weight = weight
                
                // Save the updated measurements
                saveWeightEntries()
                
                return
            }
        }
        
        // Create a new measurement if the date does not exist
        let entry = WeightEntry(date: date, weight: weight)
        
        weightEntries.append(entry)
        
        // Sort measurements by date
        weightEntries.sort { first, second in
            first.date < second.date
        }
        
        // Save measurements
        saveWeightEntries()
    }
    
    // Delete a specific weight measurement
    func deleteWeight(_ id: UUID) {
        
        weightEntries.removeAll { entry in
            
            entry.id == id
            
        }
        
        // Save after deleting
        saveWeightEntries()
        
    }
    
    
    // MARK: - Goal Weight Management
    
    // Update the user's goal weight
    func updateGoalWeight(_ newGoalWeight: Double) {
        
        // Only accept positive weight goals
        if newGoalWeight > 0 {
            
            // Update the displayed goal weight
            goalWeight = newGoalWeight
            
            // Save the updated goal
            saveGoalWeight()
            
        }
        
    }
    
    
    // MARK: - Weight Data Persistence
    
    // Save the current user's recorded weights
    func saveWeightEntries() {
        
        // Do not save if nobody is logged in
        if currentUsername.isEmpty {
            
            return
            
        }
        
        // Convert the weight array into JSON data
        if let data = try? JSONEncoder().encode(weightEntries) {
            
            // Save the data locally for this user
            UserDefaults.standard.set(data, forKey: weightEntriesKey)
            
        }
        
    }
    
    // Load saved weight measurements for the current user
    func loadWeightEntries() {
        
        // Get the saved weight data
        guard let data = UserDefaults.standard.data(forKey: weightEntriesKey) else {
            
            return
            
        }
        
        // Convert JSON data into WeightEntry objects
        if let savedWeights = try? JSONDecoder().decode([WeightEntry].self, from: data) {
            
            weightEntries = savedWeights
            
        }
        
    }
    
    
    // MARK: - Goal Weight Persistence
    
    // Save the current user's goal weight
    func saveGoalWeight() {
        
        // Do not save if nobody is logged in
        if currentUsername.isEmpty {
            
            return
            
        }
        
        // Save the goal only when a value exists
        if let goalWeight = goalWeight {
            
            UserDefaults.standard.set(goalWeight, forKey: goalWeightKey)
            
        }
        
    }
    
    // Load the current user's saved goal weight
    func loadGoalWeight() {
        
        // Check whether the user has a saved goal
        if let savedGoal = UserDefaults.standard.object(forKey: goalWeightKey) as? Double {
            
            // Restore the user's saved goal
            goalWeight = savedGoal
            
        }
        
    }
    
    
    // MARK: - User Account Management
    
    // Change the active user and load their saved information
    func setCurrentUser(_ username: String) {
        
        // Avoid reloading the same user
        if currentUsername == username {
            
            return
            
        }
        
        // Change the active user
        currentUsername = username
        
        // Clear the previous user's measurements
        weightEntries = []
        
        // Reset the goal before loading the next user's goal
        goalWeight = nil
        
        // Load the new user's saved information
        if !username.isEmpty {
            
            // Load saved weight measurements
            loadWeightEntries()
            
            // Load the user's saved goal weight
            loadGoalWeight()
            
        }
        
    }
    
    
    // MARK: - Weight Progress Calculations
    
    // Return weight measurements based on the selected time period
    func filteredWeightEntries(period: String) -> [WeightEntry] {
        
        // Determine how many days of history to display
        var days = 7
        
        if period == "Month" {
            
            days = 30
            
        }
        
        // Calculate the starting date
        let startDate = Calendar.current.date(
            
            byAdding: .day,
            value: -days,
            to: Date()
            
        ) ?? Date()
        
        // Return measurements recorded within the selected period
        return weightEntries.filter { entry in
            
            entry.date >= startDate
            
        }
        
    }
    
    // Calculate the weight change for the selected period
    func weightChange(period: String) -> Double? {
        
        // Get the filtered weight measurements
        let entries = filteredWeightEntries(period: period)
        
        // At least two measurements are needed
        if entries.count >= 2 {
            
            // Get the oldest and newest measurements
            if let firstEntry = entries.first,
               let lastEntry = entries.last {
                
                // Calculate the difference between the two weights
                return lastEntry.weight - firstEntry.weight
                
            }
            
        }
        
        // Return nil if there is not enough data
        return nil
        
    }
    
}
