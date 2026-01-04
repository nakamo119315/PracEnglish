# Research: English Learning App

**Date**: 2026-01-04
**Feature**: 001-english-learning-app

## Technology Decisions

### 1. UI Framework: SwiftUI

**Decision**: SwiftUI (iOS 15.0+)

**Rationale**:
- Apple推奨のモダンUIフレームワーク
- 宣言的UIで開発効率が高い
- iOS標準機能（TTS、通知）との統合が容易
- Constitution の Simplicity 原則に合致

**Alternatives Considered**:
- UIKit: より成熟しているが、コード量が多くなる
- React Native / Flutter: クロスプラットフォームだが、iOSのみなので不要

### 2. Data Persistence: SwiftData

**Decision**: SwiftData

**Rationale**:
- iOS 17+で利用可能な最新の永続化フレームワーク
- SwiftUIとのシームレスな統合
- Core Dataより宣言的で簡潔
- 型安全性が高い

**Alternatives Considered**:
- Core Data: 成熟しているが、ボイラープレートが多い
- Realm: 高機能だが外部依存が増える
- UserDefaults + JSON: シンプルだが、大量データには不向き

**Note**: iOS 15.0+をターゲットとする場合、SwiftDataはiOS 17+のため、iOS 15-16向けにはCore Dataへのフォールバックが必要。ただし、シンプルさを優先し、iOS 17+のみをサポートする方向で調整推奨。

### 3. Text-to-Speech: AVSpeechSynthesizer

**Decision**: iOS標準 AVSpeechSynthesizer

**Rationale**:
- オフラインで動作
- 追加のAPIキーや外部依存なし
- 英語音声の品質は実用的なレベル
- 無料で利用可能

**Alternatives Considered**:
- 事前録音音声: 高品質だが、アプリサイズ増大（200MB+）
- Google Cloud TTS: 高品質だが、オンライン必須・コスト発生
- Amazon Polly: 同上

### 4. Spaced Repetition Algorithm: SM-2

**Decision**: SM-2アルゴリズム（簡易版）

**Rationale**:
- Anki等で実績のあるアルゴリズム
- シンプルな実装が可能
- 効果的な復習スケジューリング

**Implementation Notes**:
```
次回復習日 = 現在日 + 間隔
間隔 = 前回間隔 × EF (Easiness Factor)
EF = max(1.3, EF + (0.1 - (5-品質) × (0.08 + (5-品質) × 0.02)))
```

### 5. Notification: UserNotifications

**Decision**: iOS標準 UserNotifications framework

**Rationale**:
- ローカル通知で十分（サーバー不要）
- 復習リマインダーの実装に最適
- バックグラウンド処理不要

## Data Source: 単語データ

**Decision**: アプリにバンドルされたJSONファイル

**Format**:
```json
{
  "words": [
    {
      "id": "word_001",
      "english": "apple",
      "japanese": ["りんご", "リンゴ"],
      "partOfSpeech": "noun",
      "examples": [
        {
          "english": "I eat an apple every day.",
          "japanese": "私は毎日りんごを食べます。"
        }
      ],
      "difficulty": 1,
      "category": "food"
    }
  ]
}
```

**Data Source Options**:
1. 手動作成 (時間がかかる)
2. オープンソースの単語リスト（NGSL、NAWL等）を変換
3. 辞書データのライセンス取得

**Recommendation**: NGSLベースで基礎2000語をカバー

## Architecture Pattern

**Decision**: MVVM (Model-View-ViewModel)

**Rationale**:
- SwiftUIとの相性が良い
- テスタビリティが高い
- シンプルで理解しやすい
- Constitution の Simplicity 原則に合致

**Structure**:
- **Model**: データ構造（Word, LearningProgress等）
- **View**: SwiftUI Views（宣言的UI）
- **ViewModel**: @Observable classes（ビジネスロジック）
- **Service**: 再利用可能なユーティリティ（TTS、通知等）

## iOS Version Target

**Decision**: iOS 17.0+ (SwiftData使用のため)

**Rationale**:
- SwiftDataはiOS 17+でのみ利用可能
- iOS 17+のユーザーシェアは2026年時点で80%以上と推定
- 古いバージョンのサポートは複雑さを増す（Constitution違反）

**Trade-off**:
- iOS 15-16ユーザーは使用不可
- シンプルさと最新機能のメリットを優先

## Open Questions (Resolved)

| Question | Resolution |
|----------|------------|
| ターゲットプラットフォーム | iOS のみ |
| ユーザーアカウント | 不要（ローカルのみ） |
| 音声ソース | iOS TTS |
| 単語データソース | アプリバンドル |
| iOS最低バージョン | iOS 17.0+ (SwiftData) |
