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

    // Store all recorded weight measurements
    @Published var weightEntries: [WeightEntry] = []

    // Weight goal (we will make this editable and persistent later)
    @Published var goalWeight: Double = 200.0
    
    // Track the currently logged-in user
    private var currentUsername = ""

    // Create a separate storage key for each user's weight history
    private var weightEntriesKey: String {
        return "weightEntries_\(currentUsername)"
    }

    // Get the most recently recorded weight
    var currentWeight: Double? {
        return weightEntries.last?.weight
    }

    // Add a new weight measurement
    func addWeight(_ weight: Double) {

        // Create an entry with today's date
        let newEntry = WeightEntry(
            date: Date(),
            weight: weight
        )

        // Add it to the weight history
        weightEntries.append(newEntry)
        
        // Save the updated weight history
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
    
    // Change the active user and load their saved weights
    func setCurrentUser(_ username: String) {

        // Avoid reloading the same user
        if currentUsername == username {
            return
        }

        currentUsername = username

        // Clear the previous user's weights
        weightEntries = []

        // Load saved weights for the new user
        if !username.isEmpty {
            loadWeightEntries()
        }
    }
}

