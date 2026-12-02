//
//  WeightView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 10/21/26.
//

import SwiftUI

struct WeightView: View {
    
    // Access the shared WeightViewModel from ContentView
    @ObservedObject var weightViewModel: WeightViewModel

    // Store the weight entered by the user
    @State private var weightInput: String = ""
    
    var body: some View {
        ScrollView{
            VStack(spacing: 20) {
                
                Text("Weight Tracker")
                    .font(.largeTitle)
                    .bold()
                
                HStack (spacing: 15) {

                    // Current Weight
                    VStack{
                        Text("Current weight")
                            .font(.subheadline)
                        
                        // Display the most recently recorded weight
                        if let currentWeight = weightViewModel.currentWeight {

                            Text("\(currentWeight, specifier: "%.1f") lbs")
                                .font(.title2)
                                .bold()

                        } else {

                            // Display this when the user has no saved weights
                            Text("-- lbs")
                                .font(.title2)
                                .bold()
                        }
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(12)
                    
                    // Goal Weight
                    VStack{
                        
                        Text("Goal weight")
                            .font(.subheadline)
                        
                        // Display the goal weight from WeightViewModel
                        Text("\(weightViewModel.goalWeight, specifier: "%.1f") lbs")
                            .font(.title2)
                            .bold()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(12)
                }
                
                // Weight input
                VStack{
                    
                    Text("Log weight")
                        .font(.headline)
                    
                    TextField("Enter Weight", text: $weightInput)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.decimalPad)
                    
                    Button("Save weight") {

                        // Convert the text input into a valid number
                        if let newWeight = Double(weightInput),
                           newWeight > 0 {

                            // Add the new measurement to the user's weight history
                            // The ViewModel automatically saves the updated history
                            weightViewModel.addWeight(newWeight)

                            // Clear the text field after saving
                            weightInput = ""
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    
                    // Use a softer, darker green for the Save button
                    .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(12)
                
                // Weight history
                Text("Weight History")
                    .font(.headline)
                
                //Chart placeholder
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.1))
                    .frame(height: 200)
                    .overlay{
                        VStack {
                            Image(systemName: "chart.line.uptrend.xyaxis")
                                .font(.largeTitle)
                            
                            Text("Chart comming soon")
                                .foregroundStyle(.secondary)
                        }
                    }

            }
            .padding()
        }
        
    }
}

#Preview {
    // Create a temporary ViewModel for the Xcode preview
    WeightView(weightViewModel: WeightViewModel())
}
