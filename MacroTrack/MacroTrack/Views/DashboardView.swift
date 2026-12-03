//
//  DashboardView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 10/21/26.
//
import SwiftUI
import Charts

struct DashboardView: View {
    
    // Observe the shared Food Log ViewModel
    // Allows Dashboard to update when foods are added or deleted
    @ObservedObject var foodLogViewModel: FoodLogViewModel
    
    // Allows Dashboard to change the selected tab in ContentView
    // ContentView owns this value using @State
    @Binding var selectedTab: Int
    
    // Detect Light or Dark Mode to adjust the background gradient
    @Environment(\.colorScheme) var colorScheme
    
    // MARK: - Nutrition Properties
    
    // Retrieve total calories from the food log
    var caloriesEaten: Double { return foodLogViewModel.totalCalories }
    
    // Retrieve the current user's saved calorie goal
    var calorieGoal: Double? { return foodLogViewModel.calorieGoal }
    
    // Available meal categories for the calorie chart
    let meals = ["Breakfast", "Lunch", "Dinner", "Snacks"]
    
    
    var body: some View {
        
        // Allow navigation and display title
        NavigationStack{
            
            // Gradient background
            ZStack {
                
                // Backgound gradient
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
                
                
                // Allow dashboard to scroll
                ScrollView {
                    
                    // Vertical content
                    VStack(alignment: .leading, spacing: 20) {
                        
                        // Dashboard Heading
                        Text("Today's Nutrition")
                            .font(.title2)
                            .bold()
                        
                        
                        // MARK: - Daily Calorie card
                        
                        VStack ( alignment: .leading, spacing: 15){
                            Text("Daily Calories")
                                .font(.headline)
                            // Check if the user has set a calorie goal
                            if let goal = calorieGoal, goal > 0 {

                                // Display consumed calories and calorie goal
                                Text("\(caloriesEaten, specifier: "%.0f") / \(goal, specifier: "%.0f") cal")
                                    .font(.title)
                                    .bold()

                                // Display calorie progress
                                ProgressView(
                                    value: min(caloriesEaten, goal),
                                    total: goal
                                )
                                .tint(caloriesEaten > goal ? .red : .green)

                                // Display remaining calories or calories over goal
                                if caloriesEaten > goal {

                                    Text("\(caloriesEaten - goal, specifier: "%.0f") calories over goal")
                                        .font(.caption)
                                        .foregroundStyle(.red)

                                } else {

                                    Text("\(goal - caloriesEaten, specifier: "%.0f") calories remaining")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                            } else {

                                // Display consumed calories without a goal
                                Text("\(caloriesEaten, specifier: "%.0f") / -- cal")
                                    .font(.title)
                                    .bold()

                                Text("Set a calorie goal in Settings")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)

                            } // End if/else

                        } // End Daily Calories VStack
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(15)
                        
                        // MARK: - Macro Cards
                        
                        HStack (spacing: 12) {
                            
                            // Protein
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Protein")
                                    .font(.subheadline)
                                
                                // Display total protein from all logged foods
                                Text("\(foodLogViewModel.totalProtein, specifier: "%.0f") g")
                                    .font(.title2)
                                    .bold()
                                
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemGroupedBackground))
                            .cornerRadius(15)
                            
                            
                            // Carbs
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Carbs")
                                    .font(.subheadline)
                                
                                // Display total carbohydrates from all logged foods
                                Text("\(foodLogViewModel.totalCarbs, specifier: "%.0f") g")
                                    .font(.title2)
                                    .bold()
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemGroupedBackground))
                            .cornerRadius(15)
                            
                            
                            
                            // Fat
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Fat")
                                    .font(.subheadline)
                                
                                // Display total fat from all logged foods
                                Text("\(foodLogViewModel.totalFat, specifier: "%.0f") g")
                                    .font(.title2)
                                    .bold()
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemGroupedBackground))
                            .cornerRadius(15)
                            
                        }
                        
                        // MARK: - Comparison Chart Card
                        
                        VStack(alignment: .leading, spacing: 15) {

                            Text("Calories by Meal")
                                .font(.headline)

                            // Display calories for each meal
                            Chart(meals, id: \.self) { meal in

                                // Create a bar using the total calories for the meal
                                BarMark(
                                    x: .value("Meal", meal),
                                    y: .value("Calories", foodLogViewModel.caloriesForMeal(meal))
                                )
                                
                                // Match the existing MacroTrack green color
                                // Adaptive for dark mode
                                .foregroundStyle(
                                    colorScheme == .dark
                                    ? Color(red: 0.38, green: 0.60, blue: 0.51)
                                    : Color(red: 0.18, green: 0.45, blue: 0.32)
                                )
                                
                                // Display the calorie total above each bar
                                .annotation(position: .top) {
                                    Text(String(format: "%.0f",
                                                foodLogViewModel.caloriesForMeal(meal)))
                                        .font(.caption2)
                                }
                            }
                            .frame(height: 200)
                        }

                        // Match the existing Dashboard card design
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(15)
                        
                        // MARK: - Recent Food Card
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            Text("Recent Foods")
                                .font(.headline)
                            
                            // Check if any foods have been logged
                            if foodLogViewModel.foodEntries.isEmpty {
                                Text("No foods logged yet")
                                    .foregroundStyle(.secondary)
                            } else {
                                
                                // Display the last 4 logged foods, newest first
                                ForEach(Array(foodLogViewModel.foodEntries.suffix(4).reversed())) { food in
                                    
                                    // MARK: Content of logged foods
                                    HStack {
                                        
                                        // Display food name and meal
                                        VStack(alignment: .leading) {
                                            Text(food.name)
                                            
                                            Text(food.meal)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        
                                        Spacer()
                                        
                                        // Display the food's calories
                                        Text("\(food.calories, specifier: "%.0f") cal")
                                    }
                                }
                            }
                            // Separate the recent foods from the navigation button
                            Divider()
                            
                            // MARK: - Button to view food log tab
  
                            Button {
                                
                                // Change selected tab to Food Log (tag 2)
                                selectedTab = 2
                            } label: {
                                
                                // Display button text with a right arrow
                                HStack {
                                    Text("View Full Food Log")
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(15)
                        
                    }
                    // Add space around content
                    .padding()
                    .foregroundStyle(.primary)
                    
                    // Title nav bar
                    .navigationTitle("MacroTrack")
                }
            }
        }
    }
}

#Preview {
    // Preview Dashboard using an empty Food Log
        // Use Home tab (0) as the starting selection
        DashboardView(
            foodLogViewModel: FoodLogViewModel(),
            selectedTab: .constant(0)
        )
}
