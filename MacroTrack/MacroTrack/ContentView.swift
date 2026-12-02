import SwiftUI
import Playgrounds

struct ContentView: View {
    
    @StateObject private var foodLogViewModel = FoodLogViewModel()
    
    var body: some View {
        TabView {
            // Pass the shared Food Log ViewModel to Dashboard
            DashboardView(foodLogViewModel: foodLogViewModel)
                .tabItem{
                    Label("Home", systemImage: "house.fill")
                }
            FoodSearchView(foodLogViewModel: foodLogViewModel)
                .tabItem{
                    Label("Search", systemImage: "magnifyingglass")
                }
            FoodLogView(foodLogViewModel: foodLogViewModel)
                .tabItem {
                    Label("Food Log", systemImage: "list.bullet")
                }
            WeightView()
                .tabItem {
                    Label("Weight", systemImage: "scalemass")
                }

            ProgressScreen()
                .tabItem {
                    Label("Progress", systemImage: "chart.bar")
                }
        }
    }
}

#Preview {
    ContentView()
}


