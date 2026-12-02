//
//  WeightEntry.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//
import Foundation

// Represents one recorded weight measurement
struct WeightEntry: Identifiable, Codable {

    // Unique ID for each measurement
    var id = UUID()

    // Date when the weight was recorded
    var date: Date

    // Recorded weight in pounds
    var weight: Double
}
