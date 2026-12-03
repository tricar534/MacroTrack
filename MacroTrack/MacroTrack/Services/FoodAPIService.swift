//
//  FoodAPIService.swift
//  MacroTrack
//
//  Created by Tristan carreon on 11/5/26.
//

import Foundation

// Handles API requests to USDA FoodData Central
class FoodAPIService {
    
    // MARK: - Properties
    
    // Create a shared instance of the API service
    static let shared = FoodAPIService()
    
    // USDA API base URL
    private let baseURL = "https://api.nal.usda.gov/fdc/v1"
    
    // Retrieve API key from Xcode configuration
    private var apiKey: String {
        
        Bundle.main.object(forInfoDictionaryKey: "USDA_API_KEY") as? String ?? ""
        
    }
    
    // Prevent other parts of the app from creating additional instances
    private init() {}
    
    
    // MARK: - Food Search
    
    // Search USDA foods using a search term
    func searchFoods(query: String) async throws -> [USDAFood] {
        
        // MARK: - API Key Validation
        
        // Make sure API key is configured
        guard !apiKey.isEmpty && !apiKey.contains("$(") else {
            
            print("USDA API key is missing")
            throw URLError(.userAuthenticationRequired)
            
        }
        
        
        // MARK: - URL Configuration
        
        // Create the USDA search URL
        var components = URLComponents(
            
            string: "\(baseURL)/foods/search"
            
        )!
        
        // Add search parameters
        // Include the API key, search term, and maximum number of results
        components.queryItems = [
            
            URLQueryItem(name: "api_key", value: apiKey),
            
            URLQueryItem(name: "query", value: query),
            
            URLQueryItem(name: "pageSize", value: "15")
            
        ]
        
        // Make sure the generated URL is valid
        guard let url = components.url else {
            
            throw URLError(.badURL)
            
        }
        
        
        // MARK: - HTTP Request
        
        // Create an HTTP GET request
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        // Request data from USDA and wait for the response
        let (data, response) = try await URLSession.shared.data(
            
            for: request
            
        )
        
        
        // MARK: - Response Validation
        
        // Check if request was successful
        // HTTP status code 200 indicates a successful request
        guard let httpResponse = response as? HTTPURLResponse,
              
                httpResponse.statusCode == 200 else {
            
            throw URLError(.badServerResponse)
            
        }
        
        
        // MARK: - JSON Decoding
        
        // Convert JSON into USDAFood objects
        let usdaResponse = try JSONDecoder().decode(
            
            USDAFoodResponse.self,
            
            from: data
            
        )
        
        
        // MARK: - Debugging Information
        
        // Print testing information to the Xcode console
        print("Method: GET")
        
        print("HTTP Status:", httpResponse.statusCode)
        
        print("Foods Found:", usdaResponse.foods.count)
        
        // Return array of foods to FoodSearchViewModel
        return usdaResponse.foods
        
    }
    
}
