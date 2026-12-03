//
//  SettingsView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/2/26.
//
import SwiftUI

struct SettingsView: View {
    
    // MARK: - Properties

    // Detect the current system appearance
    @Environment(\.colorScheme) var colorScheme

    // Access the shared WeightViewModel from ContentView
    // Allows SettingsView to observe changes to the weight goal
    @ObservedObject var weightViewModel: WeightViewModel
    
    // Access the shared food log and calorie goal
    @ObservedObject var foodLogViewModel: FoodLogViewModel
    
    // Receive the currently logged-in username from ContentView
    var username: String
    
    // Access the shared login information
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @AppStorage("currentUsername") private var currentUsername = ""

    // Store the goal weight entered into the TextField
    @State private var goalWeightInput = ""

    // Store the calorie goal entered by the user
    @State private var calorieGoalInput = ""
    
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
                
                // Main vertical layout for Settings
                VStack(alignment: .leading, spacing: 20) {
                    
                    // MARK: - Page Heading
                    
                    Text("Settings")
                        .font(.largeTitle)
                        .bold()
                        .frame(maxWidth: .infinity)
                    
                    // MARK: - User account
                    // Display the logged-in user's account information
                    HStack(spacing: 15) {
                        
                        // Profile icon
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 45))
                            .foregroundStyle(
                                colorScheme == .dark
                                ? Color(red: 0.38, green: 0.60, blue: 0.51)
                                : Color(red: 0.18, green: 0.45, blue: 0.32)
                            )
                        
                        // Display username and account description vertically
                        VStack(alignment: .leading, spacing: 5) {
                            
                            Text(username)
                                .font(.title2)
                                .bold()
                        }
                        
                        // Push account information toward the left
                        Spacer()
                    }
                    .padding(.vertical, 5)
                    
                    // MARK: - Weight Goal Card
                    
                    // VStack used to create the Weight Goal card
                    VStack(alignment: .leading, spacing: 15) {
                        
                        // Section title with a weight icon
                        Label("Weight Goal", systemImage: "scalemass")
                            .font(.headline)
                        
                        // Horizontal line separating the title from the content
                        Divider()
                        
                        // Display the current goal in a horizontal row
                        HStack {
                            
                            Text("Current Goal")
                            
                            // Push the goal weight to the right side
                            Spacer()
                            
                            // Check if the user has a saved weight goal
                            if let goal = weightViewModel.goalWeight {
                                
                                // Display the goal with one decimal place
                                Text("\(goal, specifier: "%.1f") lbs")
                                    .bold()
                                
                            } else {
                                
                                // Display placeholder if no goal exists
                                Text("-- lbs")
                            }
                        }
                        
                        // TextField for entering a new weight goal
                        // The dollar sign connects the input to goalWeightInput
                        TextField("Enter goal weight (lbs)", text: $goalWeightInput)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
                        
                        // Button used to update the weight goal
                        Button {
                            
                            // Convert the String input into a Double
                            // Only accept positive, finite numbers
                            if let newGoal = Double(goalWeightInput),
                               newGoal > 0,
                               newGoal < 1000,
                               newGoal.isFinite {
                                
                                // Update the goal and save it through the ViewModel
                                weightViewModel.updateGoalWeight(newGoal)
                                
                                // Clear the TextField after saving
                                goalWeightInput = ""
                            }
                            
                        } label: {
                            
                            // Display the button text
                            Text("Save Weight Goal")
                            
                            // Make the button fill the available width
                                .frame(maxWidth: .infinity)
                        }
                        
                        // Give the button a filled appearance
                        .buttonStyle(.borderedProminent)
                        
                        // Match the existing MacroTrack green color
                        .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                    }
                    
                    // Add space between the card content and its edges
                    .padding()
                    
                    // Weight Goal card has own background color auto adapts to Light and Dark Mode
                    .background(Color(.secondarySystemGroupedBackground))
                    
                    // Round the corners to create the card appearance
                    .cornerRadius(15)
                    
                    // MARK: - Nutrition Goal Card
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Label("Nutrition Goal", systemImage: "flame")
                            .font(.headline)
                        
                        Divider()
                        
                        // Display the current calorie goal
                        HStack {
                            
                            Text("Daily Calorie Goal")
                            
                            Spacer()
                            
                            if let goal = foodLogViewModel.calorieGoal {
                                
                                Text("\(goal, specifier: "%.0f") cal")
                                    .bold()
                                
                            } else {
                                
                                Text("-- cal")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        // Enter a new calorie goal
                        TextField("Enter calorie goal", text: $calorieGoalInput)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.numberPad)
                        
                        // Save the calorie goal
                        Button {
                            
                            if let newGoal = Double(calorieGoalInput),
                               newGoal > 0,
                               newGoal.isFinite {
                                
                                foodLogViewModel.updateCalorieGoal(newGoal)
                                
                                // Clear the input after saving
                                calorieGoalInput = ""
                            }
                        } label: {
                            Text("Save Calorie Goal")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                    }
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    
                    // MARK: - Account card
                    // VStack used to create the Account card
                    VStack(alignment: .leading, spacing: 15) {
                        
                        // Account section title
                        Label("Account", systemImage: "person.crop.circle")
                            .font(.headline)
                        
                        // Separate the title from the content
                        Divider()
                        
                        // Button to log out the current user
                        Button {
                            
                            // Update the shared login state
                            isLoggedIn = false
                            
                            // Clear the currently logged-in username
                            currentUsername = ""
                            
                        } label: {
                            
                            HStack {
                                
                                Text("Log Out")
                                
                                Spacer()
                                
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                            }
                            .foregroundStyle(.red)
                            
                            // Make the entire horizontal row tappable
                            .contentShape(Rectangle())
                        
                        }
                        .buttonStyle(.plain)
                    }
                    
                    // Apply the same card design as Weight Goal
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    
                } // End main VStack
                .padding()
                
            } // End ScrollView

        } // End ZStack

    } // End body

} // End SettingsView


#Preview {
    // Create a temporary ViewModel for the Xcode preview
    SettingsView(
        weightViewModel: WeightViewModel(),
        foodLogViewModel: FoodLogViewModel(),
        username: "User123"
    )
}
