import Foundation
import SwiftData

@Model
final class LearningProgress {
    @Attribute(.unique) var wordId: String
    var statusRaw: String
    var reviewCount: Int
    var lastReviewedAt: Date?
    var nextReviewAt: Date?
    var easinessFactor: Double
    var interval: Int
    var createdAt: Date
    var updatedAt: Date

    var status: LearningStatus {
        get { LearningStatus(rawValue: statusRaw) ?? .new }
        set { statusRaw = newValue.rawValue }
    }

    init(
        wordId: String,
        status: LearningStatus = .new,
        reviewCount: Int = 0,
        lastReviewedAt: Date? = nil,
        nextReviewAt: Date? = nil,
        easinessFactor: Double = 2.5,
        interval: Int = 1
    ) {
        self.wordId = wordId
        self.statusRaw = status.rawValue
        self.reviewCount = reviewCount
        self.lastReviewedAt = lastReviewedAt
        self.nextReviewAt = nextReviewAt
        self.easinessFactor = easinessFactor
        self.interval = interval
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}

enum LearningStatus: String, Codable, CaseIterable {
    case new = "new"
    case learning = "learning"
    case mastered = "mastered"

    var displayName: String {
        switch self {
        case .new: return "未学習"
        case .learning: return "学習中"
        case .mastered: return "習得済み"
        }
    }
}
