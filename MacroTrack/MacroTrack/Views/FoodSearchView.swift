//
//  FoodSearchView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 10/21/26.
//
import SwiftUI

struct FoodSearchView: View {
    
    // MARK: - Properties

    // Detect the current system appearance
    @Environment(\.colorScheme) var colorScheme

    // Store users search
    @State private var searchFood = ""
    
    // Connect to foodsearch view model
    @StateObject private var viewModel = FoodSearchViewModel()
    
    @ObservedObject var foodLogViewModel: FoodLogViewModel
    @State private var selectedFood: USDAFood?
    
    
    
    // Track search performed
    @State private var hasSearched = false
    
    // MARK: - User Interface

    var body: some View {

        ZStack {

            // Adaptive background gradient
            LinearGradient(
                colors: colorScheme == .dark
                ? [
                    Color(red: 0.06, green: 0.12, blue: 0.10),
                    Color(red: 0.12, green: 0.22, blue: 0.17)
                ]
                : [
                    Color(red: 0.78, green: 0.90, blue: 0.87),
                    Color(red: 0.96, green: 0.98, blue: 0.97)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                
            VStack(alignment: .leading, spacing: 20) {
                
                // Title
                Text("Food Search")
                    .font(.largeTitle)
                    .bold()
                    .frame(maxWidth: .infinity)
                
                // MARK: - Search Bar

                HStack(spacing: 10) {

                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)

                    TextField("Search for food...", text: $searchFood)
                        .onSubmit {
                            performSearch()
                        }
                }
                .padding()
                .background(Color(.secondarySystemGroupedBackground))
                .cornerRadius(15)
                
                // Search button
                Button {

                    performSearch()

                } label: {

                    Text("Search")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                .disabled(viewModel.isLoading)
                
                // Search results title
                Text("Search Results")
                    .font(.headline)
                
                Text("Nutrition information per 100 g")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                // Display loading
                if viewModel.isLoading {
                    ProgressView("Searching foods...")
                    
                    // Diplay API error
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                    
                    // Display returned foods
                } else if !viewModel.foods.isEmpty {

                    ForEach(viewModel.foods) { food in
                        Button {
                            selectedFood = food
                        } label: {
                            
                            VStack(alignment: .leading, spacing: 10) {
                                
                                HStack {
                                    
                                    // Food name
                                    Text(food.description)
                                        .font(.headline)
                                    
                                    Spacer()
                                    
                                    // calories
                                    if let calories = food.caloriesPer100g {
                                        
                                        Text("\(calories, specifier: "%.0f") cal")
                                            .bold()
                                    } else {
                                        Text("N/A cal")
                                    }
                                    
                                    // Image to show food card is clickable
                                    Image(systemName: "chevron.right")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                // Protein
                                if let protein = food.proteinPer100g {
                                    Text("Protein: \(protein, specifier: "%.1f") g")
                                        .bold()
                                } else {
                                    Text("Protein: N/A")
                                }
                                
                                // Carbs
                                if let carbs = food.carbsPer100g {
                                    Text("Carbs: \(carbs, specifier: "%.1f") g")
                                        .bold()
                                } else {
                                    Text("Carbs: N/A")
                                }
                                
                                // Fat
                                if let fat = food.fatPer100g {
                                    Text("Fat: \(fat, specifier: "%.1f") g")
                                        .bold()
                                } else {
                                    Text("Fat: N/A")
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(15)
                        }
                        .buttonStyle(.plain)
                    }
                    
                } else if hasSearched {
                    Text("No matching foods found")
                        .foregroundColor(.secondary)
                } else {
                    Text("Search for a food to see nutrition information")
                        .foregroundColor(.secondary)
                }
            } // End VStack

        } // End ScrollView
        .padding()

    } // End ZStack

    .sheet(item: $selectedFood) { food in
        FoodDetailSheet(
            food: food,
            foodLogViewModel: foodLogViewModel
        )
    }

} // End body
    
    // Search food using view model
    func performSearch() {
        hasSearched = true
        
        Task {
            await viewModel.searchFoods(query: searchFood)
        }
    }
}

#Preview {
    FoodSearchView(
        foodLogViewModel: FoodLogViewModel()
    )
}
