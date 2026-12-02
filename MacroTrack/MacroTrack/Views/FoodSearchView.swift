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

    // Store the user's search input
    @State private var searchFood = ""

    // Manage food searches and API results
    @StateObject private var viewModel = FoodSearchViewModel()

    // Access the shared Food Log ViewModel
    @ObservedObject var foodLogViewModel: FoodLogViewModel

    // Store the selected food for the detail sheet
    @State private var selectedFood: USDAFood?

    // Track whether a search has been performed
    @State private var hasSearched = false


    // MARK: - User Interface

    var body: some View {

        ZStack {

            // MARK: - Background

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

                    // MARK: - Page Heading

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


                    // MARK: - Search Button

                    Button {

                        performSearch()

                    } label: {

                        Text("Search")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                    .disabled(viewModel.isLoading)


                    // MARK: - Search Results

                    Text("Search Results")
                        .font(.headline)

                    Text("Nutrition information per 100 g")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    // Display loading indicator
                    if viewModel.isLoading {

                        ProgressView("Searching foods...")

                    // Display API error
                    } else if let error = viewModel.errorMessage {

                        Text(error)
                            .foregroundColor(.red)

                    // Display returned foods
                    } else if !viewModel.foods.isEmpty {

                        ForEach(viewModel.foods) { food in

                            // MARK: - Food Result Card

                            Button {

                                // Open the selected food's detail sheet
                                selectedFood = food

                            } label: {

                                VStack(alignment: .leading, spacing: 10) {

                                    // Display food name and calories
                                    HStack {

                                        Text(food.description)
                                            .font(.headline)

                                        Spacer()

                                        if let calories = food.caloriesPer100g {

                                            Text("\(calories, specifier: "%.0f") cal")
                                                .bold()

                                        } else {

                                            Text("N/A cal")
                                        }

                                        // Indicate that the food card is clickable
                                        Image(systemName: "chevron.right")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }

                                    Divider()


                                    // MARK: - Macronutrient Layout

                                    // Display macronutrients horizontally
                                    HStack(spacing: 12) {

                                        // Protein
                                        VStack(alignment: .leading, spacing: 5) {

                                            Text("Protein")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)

                                            if let protein = food.proteinPer100g {

                                                Text("\(protein, specifier: "%.1f") g")
                                                    .bold()

                                            } else {

                                                Text("N/A")
                                            }
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)

                                        // Carbs
                                        VStack(alignment: .leading, spacing: 5) {

                                            Text("Carbs")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)

                                            if let carbs = food.carbsPer100g {

                                                Text("\(carbs, specifier: "%.1f") g")
                                                    .bold()

                                            } else {

                                                Text("N/A")
                                            }
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)

                                        // Fat
                                        VStack(alignment: .leading, spacing: 5) {

                                            Text("Fat")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)

                                            if let fat = food.fatPer100g {

                                                Text("\(fat, specifier: "%.1f") g")
                                                    .bold()

                                            } else {

                                                Text("N/A")
                                            }
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)

                                    } // End macronutrient HStack

                                } // End food card VStack
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color(.secondarySystemGroupedBackground))
                                .cornerRadius(15)
                            }
                            .buttonStyle(.plain)
                        }

                    // Display empty search results
                    } else if hasSearched {

                        Text("No matching foods found")
                            .foregroundColor(.secondary)

                    // Display initial search instructions
                    } else {

                        Text("Search for a food to see nutrition information")
                            .foregroundColor(.secondary)
                    }

                } // End main VStack

            } // End ScrollView
            .padding()

        } // End ZStack


        // MARK: - Food Detail Sheet

        .sheet(item: $selectedFood) { food in

            FoodDetailSheet(
                food: food,
                foodLogViewModel: foodLogViewModel
            )
        }

    } // End body

    // MARK: - Search Function

    // Search for food using the Food Search ViewModel
    func performSearch() {

        hasSearched = true

        Task {
            await viewModel.searchFoods(query: searchFood)
        }
    }

} // End FoodSearchView


// MARK: - Preview

#Preview {

    FoodSearchView(
        foodLogViewModel: FoodLogViewModel()
    )
}
