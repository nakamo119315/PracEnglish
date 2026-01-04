import Foundation

struct Word: Codable, Identifiable, Hashable {
    let id: String
    let english: String
    let japanese: [String]
    let partOfSpeech: PartOfSpeech
    let examples: [Example]
    let difficulty: Int
    let category: String

    var primaryMeaning: String {
        japanese.first ?? ""
    }
}

struct Example: Codable, Hashable {
    let english: String
    let japanese: String
}

enum PartOfSpeech: String, Codable, CaseIterable {
    case noun = "noun"
    case verb = "verb"
    case adjective = "adjective"
    case adverb = "adverb"
    case preposition = "preposition"
    case conjunction = "conjunction"
    case other = "other"

    var displayName: String {
        switch self {
        case .noun: return "名詞"
        case .verb: return "動詞"
        case .adjective: return "形容詞"
        case .adverb: return "副詞"
        case .preposition: return "前置詞"
        case .conjunction: return "接続詞"
        case .other: return "その他"
        }
    }
}

struct WordList: Codable {
    let words: [Word]
}
