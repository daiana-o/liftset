import SwiftUI
import SwiftData

# Displays individual workout records and provides the option to repeat a workout.

struct WorkoutDetailView: View {

    @Environment(\.modelContext)
    private var context

    let workout: Workout

    @State private var viewModel = HistoryViewModel()
    @State private var message: String?

    var body: some View {

        List {

            Section("Date") {
                Text(workout.date, style: .date)
            }

            ForEach(workout.orderedExercises) {
                exercise in

                Section(exercise.name) {

                    ForEach(exercise.orderedSets) {
                        set in

                        HStack {

                            Text("Set \(set.setNumber)")

                            Spacer()

                            if let weight = set.weight {
                                Text(
                                    "\(weight, format: .number) lbs"
                                )
                            } else {
                                Text("—")
                            }

                            if let reps = set.reps {
                                Text("\(reps) reps")
                            } else {
                                Text("—")
                            }
                        }
                    }
                }
            }

            Button("Repeat Workout") {
                do {
                    try viewModel.repeatWorkout(
                        workout,
                        context: context
                    )

                    message =
                        "Workout created. Open the Workout tab."

                } catch {
                    message = error.localizedDescription
                }
            }

            if let message {
                Text(message)
            }
        }
        .navigationTitle(workout.name)
    }
}