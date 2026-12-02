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
    }

    // Delete a specific weight measurement
    func deleteWeight(_ id: UUID) {
        weightEntries.removeAll { entry in
            entry.id == id
        }
    }
}

