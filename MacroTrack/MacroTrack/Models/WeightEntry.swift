//
//  WeightEntry.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//
import Foundation

// Represents one recorded weight measurement
struct WeightEntry: Identifiable, Codable {
    
    // MARK: - Properties
    
    // Unique ID for each measurement
    var id = UUID()
    
    // Date of the weight measurement
    var date: Date
    
    // Recorded weight in pounds
    var weight: Double
}
