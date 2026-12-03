//
//  WeightView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 10/21/26.
//
import SwiftUI
import Charts

struct WeightView: View {
    
    // MARK: - Properties
    
    // Detect the current system appearance
    @Environment(\.colorScheme) var colorScheme
    
    // Access the shared WeightViewModel from ContentView
    @ObservedObject var weightViewModel: WeightViewModel
    
    // Store the weight entered by the user
    @State private var weightInput: String = ""
    
    // Store the selected date for the weight measurement
    @State private var selectedDate = Date()
    
    // Track the selected time period for the weight chart
    @State private var selectedPeriod = "Week"
    
    // Control whether all weight entries are displayed
    @State private var showAllWeights = false
    
    // Available time periods
    let periods = ["Week", "Month"]
    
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
                
                VStack(spacing: 20) {
                    
                    // MARK: - Page Heading
                    
                    Text("Weight Tracker")
                        .font(.largeTitle)
                        .bold()
                    
                    // MARK: - Weight Summary Cards
                    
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
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(15)
                        
                        // Goal Weight
                        VStack{
                            
                            Text("Goal weight")
                                .font(.subheadline)
                            
                            // Display the user's saved goal weight
                            if let goalWeight = weightViewModel.goalWeight {
                                
                                Text("\(goalWeight, specifier: "%.1f") lbs")
                                    .font(.title2)
                                    .bold()
                                
                            } else {
                                
                                // Display this when the user has not set a goal
                                Text("-- lbs")
                                    .font(.title2)
                                    .bold()
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(15)
                    }
                    
                    // MARK: - Log Weight Card
                    VStack{
                        
                        Text("Log weight")
                            .font(.headline)
                        
                        TextField("Enter Weight", text: $weightInput)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.decimalPad)
                        
                        // Allow users to select the date of their measurement
                        DatePicker(
                            "Date",
                            selection: $selectedDate,
                            in: ...Date(),
                            displayedComponents: .date
                        )
                        
                        // Save weight button
                        Button {
                            
                            // Only accept positive, finite weights below 1000 lbs
                            if let newWeight = Double(weightInput),
                               newWeight > 0,
                               newWeight < 1000,
                               newWeight.isFinite {
                                
                                // Save weight with the selected date
                                weightViewModel.addWeight(newWeight, date: selectedDate)
                                
                                // Reset input fields
                                weightInput = ""
                                selectedDate = Date()
                            }
                            
                        } label: {
                            
                            Text("Save Weight")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        
                        // Softer darker green for the Save button
                        .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    
                    // MARK: - Weight Progress Card
                    
                    VStack(alignment: .leading, spacing: 15) {
                        
                        Text("Weight Progress")
                            .font(.headline)
                        
                        // Allow the user to select a time period
                        Picker("Time Period", selection: $selectedPeriod) {
                            
                            // Display each available time period
                            ForEach(periods, id: \.self) { period in
                                
                                Text(period)
                            }
                        }
                        .pickerStyle(.segmented)
                        
                        // MARK: - Weight Change
                        
                        VStack(spacing: 5) {
                            
                            Text("Weight Change")
                                .font(.subheadline)
                            
                            // Display weight change for the selected period
                            if let change = weightViewModel.weightChange(period: selectedPeriod) {
                                
                                Text("\(change, specifier: "%+.1f") lbs")
                                    .font(.title2)
                                    .bold()
                                
                            } else {
                                
                                // Display placeholder when there is not enough data
                                Text("-- lbs")
                                    .font(.title2)
                                    .bold()
                            }
                        }
                        
                        // Match the existing weight card design
                        .frame(maxWidth: .infinity, alignment: .center)
                        
                        
                        // MARK: - Weight Progress Chart
                        
                        // Check if there are measurements within the selected period
                        if weightViewModel.filteredWeightEntries(period: selectedPeriod).isEmpty {
                            
                            Text("No weight data for this period")
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 220)
                            
                        } else {
                            
                            // Display measurements within the selected time period
                            Chart(weightViewModel.filteredWeightEntries(period: selectedPeriod)) { entry in
                                
                                // Connect weight measurements using a line
                                LineMark(
                                    x: .value("Date", entry.date, unit: .day),
                                    y: .value("Weight", entry.weight)
                                )
                                .foregroundStyle(
                                    colorScheme == .dark
                                    ? Color(red: 0.38, green: 0.60, blue: 0.51)
                                    : Color(red: 0.18, green: 0.45, blue: 0.32)
                                )
                                
                                // Display a dot for each weight measurement
                                PointMark(
                                    x: .value("Date", entry.date, unit: .day),
                                    y: .value("Weight", entry.weight)
                                )
                                .foregroundStyle(
                                    colorScheme == .dark
                                    ? Color(red: 0.38, green: 0.60, blue: 0.51)
                                    : Color(red: 0.18, green: 0.45, blue: 0.32)
                                )
                                
                                // Display the weight above each dot
                                .annotation(position: .top) {
                                    Text(String(format: "%.1f", entry.weight))
                                        .font(.caption2)
                                        .foregroundStyle(.primary)
                                }
                            }
                            
                            // Adjust date labels based on the selected period
                            .chartXAxis {
                                AxisMarks(values: .stride(
                                    by: .day,
                                    count: selectedPeriod == "Week" ? 1 : 7
                                )) {
                                    AxisGridLine()
                                    AxisTick()
                                    AxisValueLabel(format: .dateTime.month(.abbreviated).day())
                                }
                            }
                            
                            // Label the weight axis
                            .chartYAxisLabel("Weight (lbs)")
                            
                            // Label the date axis
                            .chartXAxisLabel("Date")
                            
                            // Scale the chart based on recorded weights
                            .chartYScale(domain: .automatic(includesZero: false))
                            
                            .frame(height: 220)
                        }
                        
                    } // End Weight Progress Card
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    
                    // MARK: - Weight History
                    Text("Weight History")
                        .font(.headline)
                    
                    // Check if the user has any saved weight measurements
                    if weightViewModel.weightEntries.isEmpty {
                        // Show a message when there are no measurements
                        Text("No weight entries yet.")
                            .foregroundStyle(.secondary)
                            .padding()
                        
                    } else {
                        
                        // Display five recent measurements by default
                        // Display all measurements when showAllWeights is true
                        ForEach(
                            Array(weightViewModel.weightEntries.reversed()
                                .prefix(showAllWeights ? weightViewModel.weightEntries.count : 5))
                        ) { entry in
                            
                            HStack {
                                
                                // Display the recorded weight and date
                                VStack(alignment: .leading, spacing: 5) {
                                    
                                    Text("\(entry.weight, specifier: "%.1f") lbs")
                                        .font(.headline)
                                    
                                    Text(entry.date, format: .dateTime.month(.abbreviated).day().year())
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                
                                Spacer()
                                
                                // Delete the selected weight measurement
                                Button {
                                    weightViewModel.deleteWeight(entry.id)
                                } label: {
                                    Image(systemName: "trash")
                                        .foregroundStyle(.red)
                                        .padding(8)
                                }
                                .buttonStyle(.plain)
                            }
                            .padding()
                            .background(Color(.secondarySystemGroupedBackground))
                            .cornerRadius(15)
                        }
                        
                        // MARK: - Expandable Weight History
                        
                        // Only display the button if more than five entries exist
                        if weightViewModel.weightEntries.count > 5 {
                            
                            Button {
                                
                                // Switch between showing five entries and all entries
                                showAllWeights.toggle()
                                
                            } label: {
                                
                                // Update the button text based on the current state
                                Text(showAllWeights ? "Show Less" : "Show All")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            
                            // Match the application's green button styling
                            .tint(Color(red: 0.18, green: 0.45, blue: 0.32))
                        }
                        
                    }
                    
                } // End main VStack
                .padding()
                
            } // End ScrollView
            
        } // End ZStack
        
    } // End body
    
} // End WeightView

// MARK: - Preview

#Preview {
    // Create a temporary ViewModel for the Xcode preview
    WeightView(weightViewModel: WeightViewModel())
}
