import Foundation
import SwiftData

@Model
final class QuizSession {
    var id: UUID
    var startedAt: Date
    var completedAt: Date?
    var totalQuestions: Int
    var correctCount: Int
    @Relationship(deleteRule: .cascade) var answers: [QuizAnswer]

    var score: Double {
        guard totalQuestions > 0 else { return 0 }
        return Double(correctCount) / Double(totalQuestions) * 100
    }

    var isCompleted: Bool {
        completedAt != nil
    }

    init(totalQuestions: Int) {
        self.id = UUID()
        self.startedAt = Date()
        self.completedAt = nil
        self.totalQuestions = totalQuestions
        self.correctCount = 0
        self.answers = []
    }
}

@Model
final class QuizAnswer {
    var wordId: String
    var isCorrect: Bool
    var userAnswer: String?
    var answeredAt: Date

    init(wordId: String, isCorrect: Bool, userAnswer: String? = nil) {
        self.wordId = wordId
        self.isCorrect = isCorrect
        self.userAnswer = userAnswer
        self.answeredAt = Date()
    }
}
