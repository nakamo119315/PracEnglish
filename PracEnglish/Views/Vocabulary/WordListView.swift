import SwiftUI
import SwiftData

struct WordListView: View {
    @Query private var progresses: [LearningProgress]
    @State private var searchText = ""
    @State private var selectedCategory: String?

    private var words: [Word] {
        var result = WordLoader.shared.loadWords()
        if !searchText.isEmpty {
            result = WordLoader.shared.searchWords(query: searchText)
        }
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        return result
    }

    var body: some View {
        NavigationStack {
            List(words) { word in
                NavigationLink(destination: WordDetailView(word: word)) {
                    WordRowView(word: word, progress: progressFor(word))
                }
            }
            .navigationTitle("単語帳")
            .searchable(text: $searchText, prompt: "単語を検索")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button("すべて") {
                            selectedCategory = nil
                        }
                        ForEach(WordLoader.shared.categories, id: \.self) { category in
                            Button(category) {
                                selectedCategory = category
                            }
                        }
                    } label: {
                        Label("カテゴリ", systemImage: "line.3.horizontal.decrease.circle")
                    }
                }
            }
        }
    }

    private func progressFor(_ word: Word) -> LearningProgress? {
        progresses.first { $0.wordId == word.id }
    }
}

struct WordRowView: View {
    let word: Word
    let progress: LearningProgress?

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(word.english)
                    .font(.headline)
                Text(word.primaryMeaning)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if let progress = progress {
                StatusBadge(status: progress.status)
            }
        }
        .padding(.vertical, 4)
    }
}

struct StatusBadge: View {
    let status: LearningStatus

    var body: some View {
        Text(status.displayName)
            .font(.caption)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(backgroundColor)
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }

    private var backgroundColor: Color {
        switch status {
        case .new: return .gray
        case .learning: return .orange
        case .mastered: return .green
        }
    }
}

#Preview {
    WordListView()
        .modelContainer(for: LearningProgress.self, inMemory: true)
}
