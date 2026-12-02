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
                        
                        // Check if any foods have been logged for Breakfast
                        if foodLogViewModel.foodsForMeal("Breakfast").isEmpty {
                            
                            // Display message if no foods are logged
                            Text("No foods logged")
                                .foregroundStyle(.secondary)
                        } else {
                            
                            // Loop through all foods logged under Breakfast
                            ForEach(foodLogViewModel.foodsForMeal("Breakfast")) { food in

                                // Display food information horizontally
                                HStack {
                                    VStack(alignment: .leading) {

                                        // Name of the logged food
                                        Text(food.name)

                                        // Amount consumed in grams
                                        Text("\(food.grams, specifier: "%.1f") g")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }

                                    // Push calorie information to the right
                                    Spacer()

                                    // Display calories calculated from USDA nutrition
                                    Text("\(food.calories, specifier: "%.0f") cal")
                                }
                                // Allow the user to swipe left to delete a logged food
                                .swipeActions(edge: .trailing) {

                                    // Create a red Delete button
                                    Button(role: .destructive) {

                                        // Remove the selected food using its unique ID
                                        foodLogViewModel.deleteFood(food.id)

                                    } label: {

                                        // Display the Delete label and trash icon
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                        }
                        
                    } header: {
                        HStack {
                            
                            // Display Breakfast title and icon
                            Label("Breakfast", systemImage: "sunrise")

                            Spacer()

                            // Calculate total calories for foods assigned to Breakfast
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
                               // Allow the user to swipe left on a logged food
                               .swipeActions(edge: .trailing) {

                                   // Display a red Delete button
                                   Button(role: .destructive) {

                                       // Delete this specific food using its UUID
                                       foodLogViewModel.deleteFood(food.id)

                                   } label: {

                                       // Show the Delete label and trash icon
                                       Label("Delete", systemImage: "trash")
                                   }
                               }
                           }
                        }
                    } header: {
                        HStack {
                                Label("Lunch", systemImage: "sun.max")

                                Spacer()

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
                                // Allow the user to swipe left on a logged food
                                .swipeActions(edge: .trailing) {

                                    // Display a red Delete button
                                    Button(role: .destructive) {

                                        // Delete this specific food using its UUID
                                        foodLogViewModel.deleteFood(food.id)

                                    } label: {

                                        // Show the Delete label and trash icon
                                        Label("Delete", systemImage: "trash")
                                    }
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
                        
                        // Check if any foods have been logged for Snacks
                        if foodLogViewModel.foodsForMeal("Snacks").isEmpty {
                            Text("No foods logged")
                                .foregroundStyle(.secondary)
                        } else {
                            // Loop through all foods logged under Snacks
                            ForEach(foodLogViewModel.foodsForMeal("Snacks")) { food in

                                // Display food information horizontally
                                HStack {

                                    // Display food name and quantity vertically
                                    VStack(alignment: .leading) {

                                        // Name of the logged food
                                        Text(food.name)

                                        // Amount consumed in grams
                                        Text("\(food.grams, specifier: "%.1f") g")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }

                                    // Push calorie information to the right
                                    Spacer()

                                    // Display calories calculated from USDA nutrition
                                    Text("\(food.calories, specifier: "%.0f") cal")
                                }
                                // Allow the user to swipe left on a logged food
                                .swipeActions(edge: .trailing) {

                                    // Display a red Delete button
                                    Button(role: .destructive) {

                                        // Delete this specific food using its UUID
                                        foodLogViewModel.deleteFood(food.id)

                                    } label: {

                                        // Show the Delete label and trash icon
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                        }
                    } header: {
                        HStack {
                                Label("Snacks", systemImage: "popcorn")

                                Spacer()

                                // Calculate total calories for foods assigned to Snacks
                                Text("\(foodLogViewModel.caloriesForMeal("Snacks"), specifier: "%.0f") cal")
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
