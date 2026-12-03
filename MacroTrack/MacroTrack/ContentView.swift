import SwiftUI

struct ContentView: View {
    
    // MARK: - Properties
    
    // Tracks which tab is currently selected
    @State private var selectedTab = 0
    
    // Shared ViewModel for food logging and nutrition data
    @StateObject private var foodLogViewModel = FoodLogViewModel()
    
    // Shared ViewModel for weight measurements and goals
    @StateObject private var weightViewModel = WeightViewModel()
    
    // Tracks whether the user is logged in
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    
    // Track the username selected in LoginView
    @AppStorage("currentUsername") private var currentUsername = ""
    
    
    // MARK: - User Interface
    
    var body: some View {
        
        ZStack {
            
            // Display the five tabs only when logged in
            if isLoggedIn {
                
                // Connect TabView to our selectedTab variable
                TabView(selection: $selectedTab) {
                    
                    // MARK: - Dashbaord View
                    
                    // Pass the shared Food Log ViewModel to Dashboard
                    DashboardView(foodLogViewModel: foodLogViewModel,
                                  selectedTab: $selectedTab
                    )
                    .tabItem{
                        Label("Home", systemImage: "house.fill")
                    }
                    .tag(0)
                    
                    // MARK: - Food Search view
                    
                    FoodSearchView(foodLogViewModel: foodLogViewModel)
                        .tabItem{
                            Label("Search", systemImage: "magnifyingglass")
                        }
                        .tag(1)
                    
                    // MARK: - Food Log view
                    
                    FoodLogView(foodLogViewModel: foodLogViewModel)
                        .tabItem {
                            Label("Food Log", systemImage: "list.bullet")
                        }
                        .tag(2)
                    
                    // MARK: - Weight view
                    
                    // Pass the shared WeightViewModel into the Weight Tracker
                    WeightView(weightViewModel: weightViewModel)
                        .tabItem {
                            Label("Weight", systemImage: "scalemass")
                        }
                        .tag(3)
                    
                    // MARK: - Settings view
                    
                    // Settings tab
                    SettingsView(
                        weightViewModel: weightViewModel,
                        foodLogViewModel: foodLogViewModel,
                        username: currentUsername
                    )
                    .tabItem {
                        Label("Settings", systemImage: "gearshape")
                    }
                    .tag(4)
                    
                } // End TabView
                
                // Login: five tabs slide in from the right
                // Logout: five tabs slide out to the right
                .transition(
                    .move(edge: .trailing)
                    .combined(with: .opacity)
                )
                
            } else {
                
                // MARK: - Login view
                
                // Display LoginView when logged out
                LoginView()
                
                // Login screen slides left when logging in
                // Login screen returns from the left when logging out
                    .transition(
                        .move(edge: .leading)
                        .combined(with: .opacity)
                    )
            }
            
        } // End ZStack
        
        // MARK: - Login State Management
        
        // Animate changes to login state
        .animation(.easeInOut(duration: 0.50), value: isLoggedIn)
        
        // Return to the Home tab whenever a user logs in
        .onChange(of: isLoggedIn) { oldValue, newValue in
            
            if newValue == true {
                selectedTab = 0
            }
        }
        
        // MARK: - User Data Management
        
        // Load saved food and weight data when the app opens
        .onAppear {
            foodLogViewModel.setCurrentUser(currentUsername)
            weightViewModel.setCurrentUser(currentUsername)
        }
        
        // Reload saved data whenever the logged-in user changes
        .onChange(of: currentUsername) { oldUsername, newUsername in
            foodLogViewModel.setCurrentUser(newUsername)
            weightViewModel.setCurrentUser(newUsername)
        }
        
    } // End body
    
} // End ContentView


// MARK: - Preview

#Preview {
    ContentView()
}


