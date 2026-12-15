import SwiftUI

# Creates navigation between the two features.

struct ContentView: View {

    var body: some View {
        TabView {

            WorkoutView()
                .tabItem {
                    Label(
                        "Workout",
                        systemImage: "dumbbell"
                    )
                }

            HistoryView()
                .tabItem {
                    Label(
                        "History",
                        systemImage: "clock"
                    )
                }
        }
    }
}