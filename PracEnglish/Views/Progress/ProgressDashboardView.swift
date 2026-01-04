import SwiftUI
import SwiftData

struct ProgressDashboardView: View {
    @Query private var progresses: [LearningProgress]

    private var totalWords: Int {
        WordLoader.shared.loadWords().count
    }

    private var masteredCount: Int {
        progresses.filter { $0.status == .mastered }.count
    }

    private var learningCount: Int {
        progresses.filter { $0.status == .learning }.count
    }

    private var newCount: Int {
        totalWords - masteredCount - learningCount
    }

    private var completionPercentage: Double {
        guard totalWords > 0 else { return 0 }
        return Double(masteredCount) / Double(totalWords) * 100
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // 全体進捗
                    VStack(spacing: 16) {
                        Text("学習進捗")
                            .font(.headline)

                        ZStack {
                            Circle()
                                .stroke(Color(.systemGray5), lineWidth: 16)
                                .frame(width: 180, height: 180)

                            Circle()
                                .trim(from: 0, to: completionPercentage / 100)
                                .stroke(Color.green, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                                .frame(width: 180, height: 180)
                                .rotationEffect(.degrees(-90))

                            VStack {
                                Text("\(Int(completionPercentage))%")
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                Text("\(masteredCount)/\(totalWords)")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.05), radius: 8)

                    // ステータス別カウント
                    HStack(spacing: 16) {
                        StatCard(title: "習得済み", count: masteredCount, color: .green, icon: "checkmark.circle.fill")
                        StatCard(title: "学習中", count: learningCount, color: .orange, icon: "book.fill")
                        StatCard(title: "未学習", count: newCount, color: .gray, icon: "circle")
                    }
                    .padding(.horizontal)

                    // 今日の復習
                    VStack(alignment: .leading, spacing: 12) {
                        Text("今日復習が必要な単語")
                            .font(.headline)

                        let reviewWords = getWordsForReview()
                        if reviewWords.isEmpty {
                            Text("復習が必要な単語はありません")
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .padding()
                        } else {
                            ForEach(reviewWords.prefix(5)) { progress in
                                if let word = WordLoader.shared.getWord(by: progress.wordId) {
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(word.english)
                                                .fontWeight(.medium)
                                            Text(word.primaryMeaning)
                                                .font(.subheadline)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        StatusBadge(status: progress.status)
                                    }
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                                }
                            }

                            if reviewWords.count > 5 {
                                Text("他 \(reviewWords.count - 5) 単語")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("進捗")
            .background(Color(.systemGroupedBackground))
        }
    }

    private func getWordsForReview() -> [LearningProgress] {
        SpacedRepetitionService.shared.getWordsForReview(from: progresses)
    }
}

struct StatCard: View {
    let title: String
    let count: Int
    let color: Color
    let icon: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 4)
    }
}

#Preview {
    ProgressDashboardView()
        .modelContainer(for: LearningProgress.self, inMemory: true)
}
