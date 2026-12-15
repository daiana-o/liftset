import Foundation
import Observation
import SwiftData

# Handles deleting and repeating previous workouts.

@MainActor
@Observable
final class HistoryViewModel {

    func deleteWorkout(
        _ workout: Workout,
        context: ModelContext
    ) throws {

        context.delete(workout)

        try context.save()
    }

    func repeatWorkout(
        _ previousWorkout: Workout,
        context: ModelContext
    ) throws {

        let descriptor = FetchDescriptor<Workout>(
            predicate: #Predicate<Workout> {
                !$0.isCompleted
            }
        )

        guard try context.fetchCount(descriptor) == 0
        else {
            throw WorkoutError.activeWorkoutExists
        }

        let exercises = previousWorkout
            .orderedExercises
            .map { previousExercise in

                Exercise(
                    name: previousExercise.name,
                    position: previousExercise.position,
                    sets: previousExercise
                        .orderedSets
                        .map { previousSet in

                            ExerciseSet(
                                setNumber: previousSet.setNumber
                            )
                        }
                )
            }

        let newWorkout = Workout(
            name: previousWorkout.name,
            exercises: exercises
        )

        context.insert(newWorkout)

        try context.save()
    }
}

enum WorkoutError: LocalizedError {

    case activeWorkoutExists

    var errorDescription: String? {
        switch self {
        case .activeWorkoutExists:
            return "Finish your current workout first."
        }
    }
}