//
//  USDAFood.swift
//  MacroTrack
//
//  Created by Tristan carreon on 11/12/26.
//
import Foundation

// MARK: - USDA API Response

// Represents the main JSON response from USDA
struct USDAFoodResponse: Codable {
    
    // Array of foods returned by the API
    let foods: [USDAFood]
}


// MARK: - USDA Food Model

// Represents one food returned by USDA
struct USDAFood: Identifiable, Codable {
    
    // MARK: - Food Properties
    
    // Unique food ID assigned by USDA
    let fdcId: Int
    
    // Name or description of the food
    let description: String
    
    // Nutritional information returned by USDA
    let foodNutrients: [USDANutrient]?
    
    
    // MARK: - Serving Information
    
    // USDA serving information
    let servingSize: Double?
    let servingSizeUnit: String?
    let householdServingFullText: String?
    
    
    // MARK: - Food Identification
    
    // Unique ID required for displaying foods in SwiftUI
    var id: Int {
        return fdcId
    }
    
    
    // MARK: - Nutrient Lookup
    
    // Find a nutrient by its USDA ID
    func nutrientValue(_ nutrientId: Int) -> Double? {
        
        // Loop through available nutrients
        for nutrient in foodNutrients ?? [] {
            
            // Check for the matching nutrient ID
            if nutrient.nutrientId == nutrientId {
                return nutrient.value
            }
        }
        
        // Return nil if the nutrient is unavailable
        return nil
    }
    
    
    // MARK: - Nutrition Values
    
    // Nutrition values are generally reported per 100 grams
    
    // Retrieve calories using available USDA energy nutrient IDs
    var caloriesPer100g: Double? {
        return nutrientValue(1008)
        ?? nutrientValue(2047)
        ?? nutrientValue(2048)
    }
    
    // Retrieve protein
    var proteinPer100g: Double? {
        return nutrientValue(1003)
    }
    
    // Retrieve carbohydrates
    var carbsPer100g: Double? {
        return nutrientValue(1005)
    }
    
    // Retrieve fat
    var fatPer100g: Double? {
        return nutrientValue(1004)
    }
}


// MARK: - USDA Nutrient Model

// Represents one nutritional value
struct USDANutrient: Codable {
    
    // USDA identification number for the nutrient
    let nutrientId: Int
    
    // Nutritional value returned by USDA
    let value: Double?
}
