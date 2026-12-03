//
//  FoodSearchViewModel.swift
//  MacroTrack
//
//  Created by Tristan carreon on 11/12/26.
//

import Foundation
import Combine

// View model layer
// Manages food search results and application state
@MainActor
class FoodSearchViewModel: ObservableObject {
    
    // MARK: - Properties
    
    // Store foods retrieved from USDA
    @Published var foods: [USDAFood] = []
    
    // Track whether an API request is loading
    @Published var isLoading: Bool = false
    
    // Store error messages when a search fails
    @Published var errorMessage: String? = nil
    
    
    // MARK: - API Service
    
    // Access the shared USDA API service
    private let service = FoodAPIService.shared
    
    
    // MARK: - Food Search
    
    // Search for foods using the USDA API
    func searchFoods(query: String) async {
        
        // Remove extra spaces from the search term
        let trimmedQuery = query.trimmingCharacters(
            
            in: .whitespacesAndNewlines
            
        )
        
        // Make sure the search is not empty
        guard !trimmedQuery.isEmpty else {
            
            // Clear previous results and errors
            foods = []
            errorMessage = nil
            
            return
            
        }
        
        // Start loading and clear errors
        isLoading = true
        errorMessage = nil
        
        do {
            
            // Call the API service and wait for the results
            let fetchedFoods = try await service.searchFoods(
                
                query: trimmedQuery
                
            )
            
            // Update the published food search results
            self.foods = fetchedFoods
            
        } catch {
            
            // Handle API errors and clear previous results
            self.foods = []
            
            // Store the error message for the user interface
            self.errorMessage = "Failed to search foods: \(error.localizedDescription)"
            
        }
        
        // Stop loading after the request completes
        isLoading = false
        
    }
    
}
