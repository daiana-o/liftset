import Foundation
import SwiftData

# ExerciseSet.swift

@Model
final class ExerciseSet {

    var id: UUID
    var setNumber: Int
    var weight: Double?
    var reps: Int?
    var isCompleted: Bool

    init(
        setNumber: Int,
        weight: Double? = nil,
        reps: Int? = nil,
        isCompleted: Bool = false
    ) {
        self.id = UUID()
        self.setNumber = setNumber
        self.weight = weight
        self.reps = reps
        self.isCompleted = isCompleted
    }
}