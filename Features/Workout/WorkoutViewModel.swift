import Foundation
import Observation
import SwiftData

# Handles workout-related actions and business logic.

@MainActor
@Observable
final class WorkoutViewModel {

    func createWorkout(
        name: String,
        context: ModelContext
    ) throws -> Workout {

        let workout = Workout(name: name)

        context.insert(workout)
        try context.save()

        return workout
    }

    func addExercise(
        name: String,
        to workout: Workout,
        context: ModelContext
    ) throws {

        let exercise = Exercise(
            name: name,
            position: (
                workout.exercises.map(\.position).max()
                ?? -1
            ) + 1
        )

        workout.exercises.append(exercise)

        try context.save()
    }

    func addSet(
        to exercise: Exercise,
        context: ModelContext
    ) throws {

        let newSet = ExerciseSet(
            setNumber: (
                exercise.sets.map(\.setNumber).max()
                ?? 0
            ) + 1
        )

        exercise.sets.append(newSet)

        try context.save()
    }

    func completeWorkout(
        _ workout: Workout,
        context: ModelContext
    ) throws {

        workout.isCompleted = true

        try context.save()
    }
}