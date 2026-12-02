//
//  FoodLogView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 10/21/26.
//

import SwiftUI
struct FoodLogView: View {
    
    // Connect to shared Food Log ViewModel: Gives food log access to entries through detail sheet
    @ObservedObject var foodLogViewModel: FoodLogViewModel
    
    // Arrays of food
    let breakfastFoods = [
        Food(name: "Boiled eggs", calories: 140),
        Food(name: "Banana", calories: 100)
    ]
    let lunchFoods: [Food] = [Food(name: "Pizza", calories: 300)]
    let dinnerFoods: [Food] = [Food(name: "Sushi", calories: 600)]
    let snacksFoods: [Food] = [Food(name: "Apple", calories: 80)]

    
    
    // FUNCTIONS
    
    // Calculate total calories for a meal
    func mealTotal(foods: [Food]) -> Int {
        var total = 0

        for food in foods {
            total += food.calories
        }

        return total
    }
    
    // Calculate total calories for the day
    func dailyTotal() -> Int {
        let allFoods = breakfastFoods + lunchFoods + dinnerFoods + snacksFoods

        return mealTotal(foods: allFoods)
    }
    
    var body: some View {
        
        // Navigation
        NavigationStack {
            
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: [
                        Color(red: 0.78, green: 0.90, blue: 0.87),
                        Color(red: 0.96, green: 0.98, blue: 0.97)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                
                // Food log list
                List {

                    // Daily summary
                    HStack {
                        Text("Today")
                            .bold()
                        
                        Spacer()
                        
                        Text("\(foodLogViewModel.totalCalories, specifier: "%.0f") calories logged")
                            .font(.subheadline)
                    }
                    .listRowBackground(Color.clear)

                    // Breakfast section
                    Section {
                        if foodLogViewModel.foodsForMeal("Breakfast").isEmpty {
                            Text("No foods logged")
                                .foregroundStyle(.secondary)
                        } else {
                            
                            // Create row for each food
                            ForEach(foodLogViewModel.foodsForMeal("Breakfast")) { food in

                                HStack {
                                    VStack(alignment: .leading) {

                                        Text(food.name)

                                        Text("\(food.grams, specifier: "%.1f") g")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }

                                    Spacer()

                                    Text("\(food.calories, specifier: "%.0f") cal")
                                }
                            }
                        }
                        
                    } header: {
                        HStack {
                                Label("Breakfast", systemImage: "sunrise")

                                Spacer()

                                // Breakfast calorie subtotal
                                Text("\(foodLogViewModel.caloriesForMeal("Breakfast"), specifier: "%.0f") cal")
                                    .font(.subheadline)
                        }
                    }
                    
                    // Lunch Section
                    Section {
                        
                        // Check if any foods have been logged for Lunch
                        if foodLogViewModel.foodsForMeal("Lunch").isEmpty {
                            Text("No foods logged")
                                .foregroundStyle(.secondary)
                        } else {
                            // Create row for each food
                            
                            // Loop through foods assigned to Lunch
                           ForEach(foodLogViewModel.foodsForMeal("Lunch")) { food in

                               // Display food information horizontally
                               HStack {

                                   // Display name and quantity vertically
                                   VStack(alignment: .leading) {

                                       // Logged food name
                                       Text(food.name)

                                       // Quantity consumed in grams
                                       Text("\(food.grams, specifier: "%.1f") g")
                                           .font(.caption)
                                           .foregroundColor(.secondary)
                                   }

                                   // Push calories to the right
                                   Spacer()

                                   // Calculated calories for the food
                                   Text("\(food.calories, specifier: "%.0f") cal")
                               }
                           }
                        }
                    } header: {
                        HStack {
                                Label("Lunch", systemImage: "sun.max")

                                Spacer()

                                // Breakfast calorie subtotal
                                // Calculate total calories for Lunch using the ViewModel
                                Text("\(foodLogViewModel.caloriesForMeal("Lunch"), specifier: "%.0f") cal")
                                    .font(.subheadline)
                        }
                    }
                    
                    // Dinner Section
                    Section {
                        
                        // Check if any foods have been logged for Dinner
                        if foodLogViewModel.foodsForMeal("Dinner").isEmpty {
                            Text("No foods logged")
                                .foregroundStyle(.secondary)
                        } else {
                            
                            // Loop through all foods logged under Dinner
                            ForEach(foodLogViewModel.foodsForMeal("Dinner")) { food in

                               // Display food information in a horizontal row
                               HStack {

                                   // Display the name and grams vertically
                                   VStack(alignment: .leading) {

                                       // Name of logged food
                                       Text(food.name)

                                       // Amount consumed in grams
                                       Text("\(food.grams, specifier: "%.1f") g")
                                           .font(.caption)
                                           .foregroundColor(.secondary)
                                   }

                                   // Push calories to the right
                                   Spacer()

                                   // Display the food's calculated calories
                                   Text("\(food.calories, specifier: "%.0f") cal")
                               }
                            }
                        }
                    } header: {
                        HStack {
                                Label("Dinner", systemImage: "moon")

                                Spacer()

                                // Calculate total calories for foods assigned to Dinner
                                Text("\(foodLogViewModel.caloriesForMeal("Dinner"), specifier: "%.0f") cal")
                                    .font(.subheadline)
                        }
                    }
                    
                    // Snack Section
                    Section {
                        if snacksFoods.isEmpty {
                            Text("No foods logged")
                                .foregroundStyle(.secondary)
                        } else {
                            // Create row for each food
                            ForEach(snacksFoods) { food in HStack {
                                Text("\(food.name)")
                                Spacer()
                                Text("\(food.calories) cal")
                            }}
                        }
                    } header: {
                        HStack {
                                Label("Snacks", systemImage: "popcorn")

                                Spacer()

                                // Breakfast calorie subtotal
                                Text("\(mealTotal(foods: snacksFoods)) cal")
                                    .font(.subheadline)
                        }
                    }
                    

                } // End list
                .scrollContentBackground(.hidden)
                
            } // End zstack
        .navigationTitle("Food Log")
        }
    }
}

#Preview {
    FoodLogView(foodLogViewModel: FoodLogViewModel())
}
