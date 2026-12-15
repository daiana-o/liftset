import SwiftUI
import SwiftData

# Configures SwiftData and gives the application access to local persistent storage.

@main
struct LiftSetApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            Workout.self,
            Exercise.self,
            ExerciseSet.self
        ])
    }
}