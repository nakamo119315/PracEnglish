import Foundation

final class SpacedRepetitionService {
    static let shared = SpacedRepetitionService()

    private init() {}

    /// SM-2アルゴリズムに基づいて学習進捗を更新
    /// - Parameters:
    ///   - progress: 更新対象の学習進捗
    ///   - quality: 回答の質 (0-5, 0=完全忘却, 5=完璧)
    func updateProgress(_ progress: LearningProgress, quality: Int) {
        let q = min(5, max(0, quality))

        if q >= 3 {
            // 正解の場合
            switch progress.reviewCount {
            case 0:
                progress.interval = 1
            case 1:
                progress.interval = 6
            default:
                progress.interval = Int(Double(progress.interval) * progress.easinessFactor)
            }

            // EF更新
            let ef = progress.easinessFactor + (0.1 - Double(5 - q) * (0.08 + Double(5 - q) * 0.02))
            progress.easinessFactor = max(1.3, ef)
        } else {
            // 不正解の場合
            progress.interval = 1
        }

        progress.reviewCount += 1
        progress.lastReviewedAt = Date()
        progress.nextReviewAt = Calendar.current.date(
            byAdding: .day,
            value: progress.interval,
            to: Date()
        )
        progress.status = determineStatus(progress)
        progress.updatedAt = Date()
    }

    private func determineStatus(_ progress: LearningProgress) -> LearningStatus {
        if progress.reviewCount == 0 {
            return .new
        } else if progress.interval >= 21 && progress.reviewCount >= 5 {
            return .mastered
        } else {
            return .learning
        }
    }

    /// 今日復習が必要な単語を取得
    func getWordsForReview(from progresses: [LearningProgress]) -> [LearningProgress] {
        let today = Calendar.current.startOfDay(for: Date())
        return progresses.filter { progress in
            guard let nextReview = progress.nextReviewAt else {
                return progress.status == .new
            }
            return nextReview <= today
        }
    }
}
