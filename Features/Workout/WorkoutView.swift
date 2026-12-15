import SwiftUI
import SwiftData

# This is a basic interface for starting and recording a workout.

struct WorkoutView: View {

    @Environment(\.modelContext)
    private var context

    @Query(
        filter: #Predicate<Workout> {
            !$0.isCompleted
        },
        sort: \Workout.date,
        order: .reverse
    )
    private var activeWorkouts: [Workout]

    @State private var viewModel = WorkoutViewModel()
    @State private var workoutName = ""
    @State private var exerciseName = ""
    @State private var errorMessage: String?

    var body: some View {

        NavigationStack {
            Form {

                if let workout = activeWorkouts.first {

                    Section("Current Workout") {
                        Text(workout.name)
                    }

                    Section("Add Exercise") {
                        TextField(
                            "Exercise name",
                            text: $exerciseName
                        )

                        Button("Add Exercise") {
                            perform {
                                try viewModel.addExercise(
                                    name: exerciseName,
                                    to: workout,
                                    context: context
                                )

                                exerciseName = ""
                            }
                        }
                        .disabled(
                            exerciseName.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            ).isEmpty
                        )
                    }

                    ForEach(workout.orderedExercises) {
                        exercise in

                        Section(exercise.name) {

                            ForEach(exercise.orderedSets) {
                                set in

                                exerciseSetRow(set)
                            }

                            Button("Add Set") {
                                perform {
                                    try viewModel.addSet(
                                        to: exercise,
                                        context: context
                                    )
                                }
                            }
                        }
                    }

                    Button("Finish Workout") {
                        perform {
                            try viewModel.completeWorkout(
                                workout,
                                context: context
                            )
                        }
                    }

                } else {

                    TextField(
                        "Workout name",
                        text: $workoutName
                    )

                    Button("Start Workout") {
                        perform {
                            _ = try viewModel.createWorkout(
                                name: workoutName,
                                context: context
                            )

                            workoutName = ""
                        }
                    }
                    .disabled(
                        workoutName.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )
                }

                if let errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Workout")
        }
    }

    private func exerciseSetRow(
        _ set: ExerciseSet
    ) -> some View {

        @Bindable var set = set

        return HStack {

            Text("\(set.setNumber)")
                .frame(width: 25)

            TextField(
                "Weight",
                value: $set.weight,
                format: .number
            )
            .keyboardType(.decimalPad)

            TextField(
                "Reps",
                value: $set.reps,
                format: .number
            )
            .keyboardType(.numberPad)

            Toggle(
                "Completed",
                isOn: $set.isCompleted
            )
            .labelsHidden()
        }
    }

    private func perform(
        _ action: () throws -> Void
    ) {
        do {
            try action()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}