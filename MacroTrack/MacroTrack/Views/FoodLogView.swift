//
//  FoodLogView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 10/21/26.
//
import SwiftUI
struct FoodLogView: View {
    
    // MARK: - Properties
    
    // Detect the current system appearance
    @Environment(\.colorScheme) var colorScheme
    
    // Connect to shared Food Log ViewModel
    @ObservedObject var foodLogViewModel: FoodLogViewModel
    
    // MARK: - User Interface
    
    var body: some View {
        
        // Navigation
        NavigationStack {
            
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
                
                
                // MARK: - Food Log List
                
                List {
                    
                    // MARK: - Nutrition Summary
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Text("Nutrition Summary")
                            .font(.headline)
                        
                        // Display total calories from logged foods
                        Text("\(foodLogViewModel.totalCalories, specifier: "%.0f") cal")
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
                                
                                Text("\(foodLogViewModel.totalProtein, specifier: "%.0f") g")
                                    .bold()
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            
                            // Carbs
                            VStack(alignment: .leading, spacing: 5) {
                                
                                Text("Carbs")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                Text("\(foodLogViewModel.totalCarbs, specifier: "%.0f") g")
                                    .bold()
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            
                            // Fat
                            VStack(alignment: .leading, spacing: 5) {
                                
                                Text("Fat")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                
                                Text("\(foodLogViewModel.totalFat, specifier: "%.0f") g")
                                    .bold()
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        
                    } // End nutrition summary
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    
                    // MARK: - Breakfast Section
                    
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
                                        
                                        // Display consumed weight and macronutrients
                                        HStack(spacing: 6) {
                                            
                                            Text("\(food.grams, specifier: "%.1f") g")
                                                .foregroundColor(.secondary)
                                            
                                            Text("P: \(food.protein, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .blue : Color(red: 0.10, green: 0.35, blue: 0.65))
                                            
                                            Text("C: \(food.carbs, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .orange : Color(red: 0.70, green: 0.35, blue: 0.05))
                                            
                                            Text("F: \(food.fat, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .purple : Color(red: 0.50, green: 0.20, blue: 0.65))
                                        }
                                        .font(.caption)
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
                    
                    // MARK: - Lunch Section
                    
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
                                        
                                        // Display consumed weight and macronutrients
                                        HStack(spacing: 6) {
                                            
                                            Text("\(food.grams, specifier: "%.1f") g")
                                                .foregroundColor(.secondary)
                                            
                                            Text("P: \(food.protein, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .blue : Color(red: 0.10, green: 0.35, blue: 0.65))
                                            
                                            Text("C: \(food.carbs, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .orange : Color(red: 0.70, green: 0.35, blue: 0.05))
                                            
                                            Text("F: \(food.fat, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .purple : Color(red: 0.50, green: 0.20, blue: 0.65))
                                        }
                                        .font(.caption)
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
                    
                    // MARK: - Dinner Section
                    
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
                                        
                                        // Display consumed weight and macronutrients
                                        HStack(spacing: 6) {
                                            
                                            Text("\(food.grams, specifier: "%.1f") g")
                                                .foregroundColor(.secondary)
                                            
                                            Text("P: \(food.protein, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .blue : Color(red: 0.10, green: 0.35, blue: 0.65))
                                            
                                            Text("C: \(food.carbs, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .orange : Color(red: 0.70, green: 0.35, blue: 0.05))
                                            
                                            Text("F: \(food.fat, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .purple : Color(red: 0.50, green: 0.20, blue: 0.65))
                                        }
                                        .font(.caption)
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
                    
                    // MARK: - Snacks Section
                    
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
                                        
                                        // Display consumed weight and macronutrients
                                        HStack(spacing: 6) {
                                            
                                            Text("\(food.grams, specifier: "%.1f") g")
                                                .foregroundColor(.secondary)
                                            
                                            Text("P: \(food.protein, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .blue : Color(red: 0.10, green: 0.35, blue: 0.65))
                                            
                                            Text("C: \(food.carbs, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .orange : Color(red: 0.70, green: 0.35, blue: 0.05))
                                            
                                            Text("F: \(food.fat, specifier: "%.0f")g")
                                                .foregroundColor(colorScheme == .dark ? .purple : Color(red: 0.50, green: 0.20, blue: 0.65))
                                        }
                                        .font(.caption)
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

// MARK: - Preview

#Preview {
    FoodLogView(foodLogViewModel: FoodLogViewModel())
}
