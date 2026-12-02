import SwiftUI
import Playgrounds

struct ContentView: View {
    
    // Tracks which tab is currently selected
    @State private var selectedTab = 0
    
    @StateObject private var foodLogViewModel = FoodLogViewModel()

    var body: some View {
        
        // Connect TabView to our selectedTab variable
        TabView(selection: $selectedTab) {
            
            // Pass the shared Food Log ViewModel to Dashboard
            DashboardView(foodLogViewModel: foodLogViewModel,
                          selectedTab: $selectedTab
            )
                .tabItem{
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            FoodSearchView(foodLogViewModel: foodLogViewModel)
                .tabItem{
                    Label("Search", systemImage: "magnifyingglass")
                }
                .tag(1)
            FoodLogView(foodLogViewModel: foodLogViewModel)
                .tabItem {
                    Label("Food Log", systemImage: "list.bullet")
                }
                .tag(2)
            
            WeightView()
                .tabItem {
                    Label("Weight", systemImage: "scalemass")
                }
                .tag(3)

            ProgressScreen()
                .tabItem {
                    Label("Progress", systemImage: "chart.bar")
                }
                .tag(4)
        }
    }
}

#Preview {
    ContentView()
}


