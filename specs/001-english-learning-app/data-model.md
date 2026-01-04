# Data Model: English Learning App

**Date**: 2026-01-04
**Feature**: 001-english-learning-app

## Overview

SwiftDataを使用したローカルデータモデル。単語データはJSONからロードされ、学習進捗はSwiftDataで永続化される。

## Entity Relationship Diagram

```
┌─────────────────┐       ┌─────────────────────┐
│      Word       │       │  LearningProgress   │
├─────────────────┤       ├─────────────────────┤
│ id: String (PK) │◄──────│ wordId: String (FK) │
│ english: String │       │ status: Status      │
│ japanese: [Str] │       │ reviewCount: Int    │
│ partOfSpeech    │       │ lastReviewedAt      │
│ examples: [Ex]  │       │ nextReviewAt        │
│ difficulty: Int │       │ easinessFactor      │
│ category: String│       │ interval: Int       │
└─────────────────┘       └─────────────────────┘
         │
         │ 1:N
         ▼
┌─────────────────┐
│    Example      │
├─────────────────┤
│ english: String │
│ japanese: String│
└─────────────────┘

┌─────────────────────┐       ┌─────────────────────┐
│    QuizSession      │       │    QuizAnswer       │
├─────────────────────┤       ├─────────────────────┤
│ id: UUID (PK)       │◄──────│ sessionId: UUID(FK) │
│ startedAt: Date     │       │ wordId: String      │
│ completedAt: Date?  │       │ isCorrect: Bool     │
│ totalQuestions: Int │       │ answeredAt: Date    │
│ correctCount: Int   │       └─────────────────────┘
└─────────────────────┘

┌─────────────────────┐
│    UserSettings     │
├─────────────────────┤
│ dailyGoal: Int      │
│ reminderEnabled     │
│ reminderTime: Date  │
│ autoPlayAudio: Bool │
│ voiceSpeed: Double  │
└─────────────────────┘
```

## Entities

### Word (単語) - Read-Only, from JSON

アプリにバンドルされた単語データ。起動時にJSONからロード。

```swift
struct Word: Codable, Identifiable {
    let id: String                    // "word_001"
    let english: String               // "apple"
    let japanese: [String]            // ["りんご", "リンゴ"]
    let partOfSpeech: PartOfSpeech    // .noun
    let examples: [Example]           // 例文リスト
    let difficulty: Int               // 1-5
    let category: String              // "food"
}

struct Example: Codable {
    let english: String               // "I eat an apple."
    let japanese: String              // "私はりんごを食べます。"
}

enum PartOfSpeech: String, Codable {
    case noun, verb, adjective, adverb, preposition, conjunction, other
}
```

**Validation Rules**:
- `id`: 一意、空でないこと
- `english`: 空でないこと
- `japanese`: 少なくとも1つの意味
- `difficulty`: 1-5の範囲
- `examples`: 少なくとも1つ

### LearningProgress (学習進捗) - SwiftData

ユーザーの単語ごとの学習進捗を永続化。

```swift
@Model
final class LearningProgress {
    @Attribute(.unique) var wordId: String
    var status: LearningStatus        // .new, .learning, .mastered
    var reviewCount: Int              // 復習回数
    var lastReviewedAt: Date?         // 最終復習日時
    var nextReviewAt: Date?           // 次回復習予定日時
    var easinessFactor: Double        // SM-2 EF値 (1.3-2.5)
    var interval: Int                 // 復習間隔（日）
    var createdAt: Date
    var updatedAt: Date
}

enum LearningStatus: String, Codable {
    case new        // 未学習
    case learning   // 学習中
    case mastered   // 習得済み
}
```

**State Transitions**:
```
new → learning (初回学習時)
learning → mastered (interval >= 21日 かつ reviewCount >= 5)
mastered → learning (クイズで不正解の場合)
```

**Validation Rules**:
- `easinessFactor`: 1.3 ≤ EF ≤ 2.5
- `interval`: 1以上
- `reviewCount`: 0以上

### QuizSession (クイズセッション) - SwiftData

クイズの実行記録。

```swift
@Model
final class QuizSession {
    var id: UUID
    var startedAt: Date
    var completedAt: Date?
    var totalQuestions: Int
    var correctCount: Int
    @Relationship(deleteRule: .cascade)
    var answers: [QuizAnswer]

    var score: Double {
        guard totalQuestions > 0 else { return 0 }
        return Double(correctCount) / Double(totalQuestions) * 100
    }
}

@Model
final class QuizAnswer {
    var wordId: String
    var isCorrect: Bool
    var userAnswer: String?
    var answeredAt: Date
}
```

### UserSettings (ユーザー設定) - SwiftData

アプリ設定。シングルトンとして1レコードのみ。

```swift
@Model
final class UserSettings {
    var dailyGoal: Int                // 1日の目標単語数 (default: 20)
    var reminderEnabled: Bool         // リマインダー有効 (default: false)
    var reminderTime: Date            // リマインダー時刻 (default: 9:00)
    var autoPlayAudio: Bool           // 自動音声再生 (default: true)
    var voiceSpeed: Double            // TTS速度 (0.5-2.0, default: 1.0)

    static var `default`: UserSettings {
        UserSettings(
            dailyGoal: 20,
            reminderEnabled: false,
            reminderTime: Calendar.current.date(from: DateComponents(hour: 9))!,
            autoPlayAudio: true,
            voiceSpeed: 1.0
        )
    }
}
```

## Data Operations

### 単語データロード

```swift
// アプリ起動時にJSONから単語をロード
func loadWords() -> [Word] {
    guard let url = Bundle.main.url(forResource: "words", withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let words = try? JSONDecoder().decode(WordList.self, from: data)
    else { return [] }
    return words.words
}
```

### 学習進捗の更新 (SM-2)

```swift
func updateProgress(wordId: String, quality: Int) {
    // quality: 0-5 (0=完全忘却, 5=完璧)
    let progress = fetchOrCreate(wordId: wordId)

    if quality >= 3 {
        progress.interval = quality == 3 ? 1 : progress.interval * Int(progress.easinessFactor)
        progress.easinessFactor = max(1.3, progress.easinessFactor + (0.1 - Double(5 - quality) * 0.08))
    } else {
        progress.interval = 1
    }

    progress.reviewCount += 1
    progress.lastReviewedAt = Date()
    progress.nextReviewAt = Calendar.current.date(byAdding: .day, value: progress.interval, to: Date())
    progress.status = determineStatus(progress)
    progress.updatedAt = Date()
}
```

## Indexes

- `LearningProgress.wordId` - 単語ID検索用
- `LearningProgress.status` - ステータスフィルタ用
- `LearningProgress.nextReviewAt` - 復習対象取得用
- `QuizSession.startedAt` - 履歴表示用

## Data Migration Strategy

SwiftDataのスキーマバージョニングを使用:

```swift
enum SchemaV1: VersionedSchema {
    static let versionIdentifier = Schema.Version(1, 0, 0)
    static let models: [any PersistentModel.Type] = [
        LearningProgress.self,
        QuizSession.self,
        QuizAnswer.self,
        UserSettings.self
    ]
}
```
