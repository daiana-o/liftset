import SwiftUI
import SwiftData

# Retrieves and displays completed workouts.

struct HistoryView: View {

    @Environment(\.modelContext)
    private var context

    @Query(
        filter: #Predicate<Workout> {
            $0.isCompleted
        },
        sort: \Workout.date,
        order: .reverse
    )
    private var workouts: [Workout]

    @State private var viewModel = HistoryViewModel()
    @State private var errorMessage: String?

    var body: some View {

        NavigationStack {

            List {

                ForEach(workouts) { workout in

                    NavigationLink {
                        WorkoutDetailView(
                            workout: workout
                        )
                    } label: {

                        VStack(alignment: .leading) {

                            Text(workout.name)
                                .font(.headline)

                            Text(
                                workout.date,
                                style: .date
                            )
                            .foregroundStyle(.secondary)

                            Text(
                                "\(workout.exercises.count) exercises"
                            )
                        }
                    }
                    .swipeActions {

                        Button(
                            "Delete",
                            role: .destructive
                        ) {
                            do {
                                try viewModel.deleteWorkout(
                                    workout,
                                    context: context
                                )
                            } catch {
                                errorMessage =
                                    error.localizedDescription
                            }
                        }
                    }
                }

                if let errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("History")
        }
    }
}