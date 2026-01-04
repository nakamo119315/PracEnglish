import Foundation

final class WordLoader {
    static let shared = WordLoader()

    private var cachedWords: [Word]?

    private init() {}

    func loadWords() -> [Word] {
        if let cached = cachedWords {
            return cached
        }

        guard let url = Bundle.main.url(forResource: "words", withExtension: "json") else {
            print("words.json not found in bundle")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let wordList = try JSONDecoder().decode(WordList.self, from: data)
            cachedWords = wordList.words
            return wordList.words
        } catch {
            print("Failed to load words: \(error)")
            return []
        }
    }

    func getWord(by id: String) -> Word? {
        loadWords().first { $0.id == id }
    }

    func searchWords(query: String) -> [Word] {
        guard !query.isEmpty else { return loadWords() }
        let lowercased = query.lowercased()
        return loadWords().filter { word in
            word.english.lowercased().contains(lowercased) ||
            word.japanese.contains { $0.contains(query) }
        }
    }

    func filterByCategory(_ category: String) -> [Word] {
        guard !category.isEmpty else { return loadWords() }
        return loadWords().filter { $0.category == category }
    }

    func filterByDifficulty(_ difficulty: Int) -> [Word] {
        loadWords().filter { $0.difficulty == difficulty }
    }

    var categories: [String] {
        Array(Set(loadWords().map { $0.category })).sorted()
    }
}
