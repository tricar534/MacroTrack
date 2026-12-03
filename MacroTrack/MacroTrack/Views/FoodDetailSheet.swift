//
//  FoodDetailSheet.swift
//  MacroTrack
//
//  Created by Tristan carreon on 11/22/26.
//
import SwiftUI

struct FoodDetailSheet: View {
    
    // MARK: - Properties

    // Detect the current system appearance
    @Environment(\.colorScheme) var colorScheme

    // Food selected from USDA
    let food: USDAFood

    // Shared Food Log ViewModel
    @ObservedObject var foodLogViewModel: FoodLogViewModel

    // Used to close the sheet
    @Environment(\.dismiss) private var dismiss

    // User input
    @State private var servingSize = "1"
    @State private var selectedMeal = "Breakfast"

    // MARK: - Serving and Nutrition Calculations
    
    // Convert input into a number
        var servings: Double? {
            guard let value = Double(servingSize),
                  value > 0,
                  value.isFinite else {
                return nil
            }
            
            return value
        }
            
    // Check whether USDA provides a gram-based serving
    var hasServingSize: Bool {
        guard let size = food.servingSize,
              let unit = food.servingSizeUnit else {
            return false
        }

        return size > 0 &&
               size.isFinite &&
               unit.lowercased() == "g"
    }

    // Determine grams in one serving or reference portion
    var gramsPerServing: Double {
        if hasServingSize {
            return food.servingSize ?? 100
        }

        return 100
    }
    
    // Calculate total grams from the quantity selected
    var totalGrams: Double? {
        guard let servings = servings else {
            return nil
        }

        let result = servings * gramsPerServing

        if result.isFinite {
            return result
        }

        return nil
    }

    // Check whether the food can be added
    var canAddFood: Bool {
        return totalGrams != nil &&
               food.caloriesPer100g != nil &&
               food.proteinPer100g != nil &&
               food.carbsPer100g != nil &&
               food.fatPer100g != nil
    }

    
    // MARK: - User Interface

    var body: some View {

        ZStack {

            // MARK: - Background

            LinearGradient(
                colors: colorScheme == .dark
                ? [
                    Color(red: 0.06, green: 0.12, blue: 0.10),
                    Color(red: 0.12, green: 0.22, blue: 0.17)
                ]
                : [
                    Color(red: 0.44, green: 0.74, blue: 0.57),
                    Color(red: 0.77, green: 0.91, blue: 0.82)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Page Heading

                    Text("Add Food")
                        .font(.largeTitle)
                        .bold()


                    // MARK: - Food and Serving Card

                    VStack(alignment: .leading, spacing: 15) {

                        // Display selected food
                        Text(food.description)
                            .font(.title3)
                            .bold()

                        // Display serving information
                        if hasServingSize {

                            Text("1 serving = \(gramsPerServing, specifier: "%.1f") g")
                                .foregroundStyle(.secondary)

                        } else {

                            Text("1 reference portion = 100 g")
                                .foregroundStyle(.secondary)
                        }

                        Divider()

                        // Enter number of servings
                        Text(hasServingSize
                             ? "Number of Servings"
                             : "Number of 100 g Portions")
                            .font(.headline)

                        TextField("Enter quantity", text: $servingSize)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)

                        // Choose a meal
                        HStack {

                            Text("Meal")

                            Spacer()

                            Picker("Meal", selection: $selectedMeal) {

                                Text("Breakfast").tag("Breakfast")
                                Text("Lunch").tag("Lunch")
                                Text("Dinner").tag("Dinner")
                                Text("Snacks").tag("Snacks")
                            }
                            .pickerStyle(.menu)
                            .labelsHidden()
                            .tint(
                                colorScheme == .dark
                                ? Color(red: 0.38, green: 0.60, blue: 0.51)
                                : Color(red: 0.18, green: 0.45, blue: 0.32)
                            )
                        }

                    } // End serving card
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)

                    // MARK: - Calculated Nutrition Card

                    VStack(alignment: .leading, spacing: 15) {

                        Text("Calculated Nutrition")
                            .font(.headline)

                        // Display calculated nutrition for the selected portion
                        if let grams = totalGrams,
                           let calories = food.caloriesPer100g,
                           let protein = food.proteinPer100g,
                           let carbs = food.carbsPer100g,
                           let fat = food.fatPer100g {

                            // Display total weight
                            Text("Total Weight: \(grams, specifier: "%.1f") g")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            // Display total calories
                            Text("\(calories * grams / 100, specifier: "%.0f") cal")
                                .font(.largeTitle)
                                .bold()

                            Divider()

                            // Display macronutrients horizontally
                            HStack(spacing: 12) {

                                // Protein
                                VStack(alignment: .leading, spacing: 5) {

                                    Text("Protein")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    Text("\(protein * grams / 100, specifier: "%.1f") g")
                                        .bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)

                                // Carbs
                                VStack(alignment: .leading, spacing: 5) {

                                    Text("Carbs")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    Text("\(carbs * grams / 100, specifier: "%.1f") g")
                                        .bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)

                                // Fat
                                VStack(alignment: .leading, spacing: 5) {

                                    Text("Fat")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    Text("\(fat * grams / 100, specifier: "%.1f") g")
                                        .bold()
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)

                            } // End macronutrient HStack

                        } else {

                            Text("Enter a valid quantity. Nutrition information must be available.")
                                .foregroundStyle(.secondary)
                        }

                    } // End nutrition card
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    
                    // MARK: - Nutrition Data Source

                    Label("Nutrition values provided by USDA",
                          systemImage: "info.circle")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                    
                    // MARK: - Add Food Button

                    Button {

                        addFood()

                    } label: {

                        Label("Add Food", systemImage: "plus")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                    .disabled(!canAddFood)

                } // End main VStack
                .padding()

            } // End ScrollView

        } // End ZStack

    } // End body

    // MARK: - Food Logging

    // Create and add a logged food entry
    func addFood() {

        guard let grams = totalGrams,
              let calories = food.caloriesPer100g,
              let protein = food.proteinPer100g,
              let carbs = food.carbsPer100g,
              let fat = food.fatPer100g else {
            return
        }

        let newEntry = FoodEntry(
            fdcId: food.fdcId,
            name: food.description,
            grams: grams,
            meal: selectedMeal,
            caloriesPer100g: calories,
            proteinPer100g: protein,
            carbsPer100g: carbs,
            fatPer100g: fat
        )

        foodLogViewModel.addFood(newEntry)

        dismiss()
    }
}

// MARK: - Preview

#Preview {
    FoodDetailSheet(
        food: USDAFood(
            fdcId: 1,
            description: "Chicken Breast",
            foodNutrients: [
                USDANutrient(nutrientId: 1008, value: 165),
                USDANutrient(nutrientId: 1003, value: 31),
                USDANutrient(nutrientId: 1005, value: 0),
                USDANutrient(nutrientId: 1004, value: 3.6)
            ],
            servingSize: 100,
            servingSizeUnit: "g",
            householdServingFullText: nil
        ),
        foodLogViewModel: FoodLogViewModel()
    )
}
