import Foundation
import SwiftData

# Represents a workout containing multiple exercises.

@Model
final class Workout {

    var id: UUID
    var name: String
    var date: Date
    var isCompleted: Bool

    @Relationship(deleteRule: .cascade)
    var exercises: [Exercise]

    init(
        name: String,
        date: Date = .now,
        isCompleted: Bool = false,
        exercises: [Exercise] = []
    ) {
        self.id = UUID()
        self.name = name
        self.date = date
        self.isCompleted = isCompleted
        self.exercises = exercises
    }

    var orderedExercises: [Exercise] {
        exercises.sorted {
            $0.position < $1.position
        }
    }
}