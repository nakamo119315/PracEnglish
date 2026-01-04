import SwiftUI
import SwiftData

struct WordDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var progresses: [LearningProgress]

    let word: Word

    private var progress: LearningProgress? {
        progresses.first { $0.wordId == word.id }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // 単語ヘッダー
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(word.english)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        Spacer()
                        Button(action: speakWord) {
                            Image(systemName: "speaker.wave.3.fill")
                                .font(.title2)
                                .foregroundStyle(.blue)
                        }
                    }
                    Text(word.partOfSpeech.displayName)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                // 意味
                VStack(alignment: .leading, spacing: 8) {
                    Text("意味")
                        .font(.headline)
                    ForEach(word.japanese, id: \.self) { meaning in
                        Text("・\(meaning)")
                            .font(.body)
                    }
                }

                // 例文
                VStack(alignment: .leading, spacing: 12) {
                    Text("例文")
                        .font(.headline)
                    ForEach(word.examples, id: \.english) { example in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(example.english)
                                    .font(.body)
                                Spacer()
                                Button(action: { speakExample(example.english) }) {
                                    Image(systemName: "speaker.wave.2")
                                        .foregroundStyle(.blue)
                                }
                            }
                            Text(example.japanese)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }

                // 学習ボタン
                HStack(spacing: 16) {
                    Button(action: markAsLearning) {
                        Label("学習中", systemImage: "book.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)

                    Button(action: markAsMastered) {
                        Label("覚えた", systemImage: "checkmark.circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.top)
            }
            .padding()
        }
        .navigationTitle(word.english)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func speakWord() {
        TTSService.shared.speak(word.english)
    }

    private func speakExample(_ text: String) {
        TTSService.shared.speak(text)
    }

    private func markAsLearning() {
        updateProgress(status: .learning)
    }

    private func markAsMastered() {
        updateProgress(status: .mastered)
    }

    private func updateProgress(status: LearningStatus) {
        if let existing = progress {
            existing.status = status
            existing.updatedAt = Date()
        } else {
            let newProgress = LearningProgress(wordId: word.id, status: status)
            modelContext.insert(newProgress)
        }
    }
}

#Preview {
    NavigationStack {
        WordDetailView(word: Word(
            id: "preview",
            english: "apple",
            japanese: ["りんご", "リンゴ"],
            partOfSpeech: .noun,
            examples: [Example(english: "I eat an apple.", japanese: "私はりんごを食べます。")],
            difficulty: 1,
            category: "food"
        ))
    }
    .modelContainer(for: LearningProgress.self, inMemory: true)
}
