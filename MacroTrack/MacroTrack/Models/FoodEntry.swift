//
//  FoodEntry.swift
//  MacroTrack
//
//  Created by Tristan carreon on 11/12/26.
//
import Foundation

// Represents a food added to the Food Log
struct FoodEntry: Identifiable, Codable {
    
    // MARK: - Food Identification
    
    // Unique ID for each logged entry
    var id = UUID()
    
    // USDA food ID
    let fdcId: Int
    
    
    // MARK: - Food Information
    
    // Name of the logged food
    var name: String
    
    // Amount consumed in grams
    var grams: Double
    
    // Meal assigned to the food
    var meal: String
    
    
    // MARK: - Nutrition Properties
    
    // Original nutritional values per 100 grams
    var caloriesPer100g: Double
    var proteinPer100g: Double
    var carbsPer100g: Double
    var fatPer100g: Double
    
    
    // MARK: - Nutrition Calculations
    
    // Calculate calories based on quantity consumed
    var calories: Double {
        return caloriesPer100g * grams / 100
    }
    
    // Calculate protein based on quantity consumed
    var protein: Double {
        return proteinPer100g * grams / 100
    }
    
    // Calculate carbohydrates based on quantity consumed
    var carbs: Double {
        return carbsPer100g * grams / 100
    }
    
    // Calculate fat based on quantity consumed
    var fat: Double {
        return fatPer100g * grams / 100
    }
}
