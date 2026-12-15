import Foundation
import SwiftData

# Represents an exercise containing multiple sets.

@Model
final class Exercise {

    var id: UUID
    var name: String
    var position: Int

    @Relationship(deleteRule: .cascade)
    var sets: [ExerciseSet]

    init(
        name: String,
        position: Int = 0,
        sets: [ExerciseSet] = []
    ) {
        self.id = UUID()
        self.name = name
        self.position = position
        self.sets = sets
    }

    var orderedSets: [ExerciseSet] {
        sets.sorted {
            $0.setNumber < $1.setNumber
        }
    }
}