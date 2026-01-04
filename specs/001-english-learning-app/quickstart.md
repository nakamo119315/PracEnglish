# Quickstart: English Learning App

**Date**: 2026-01-04
**Feature**: 001-english-learning-app

## Prerequisites

- macOS 14.0+ (Sonoma)
- Xcode 15.0+
- iOS 17.0+ シミュレータまたは実機

## Setup

### 1. プロジェクトを開く

```bash
cd PracEnglish
open PracEnglish.xcodeproj
```

### 2. ビルド & 実行

1. Xcode でシミュレータ（iPhone 15 推奨）を選択
2. `Cmd + R` でビルド & 実行

### 3. 初回起動

- アプリ起動時に2000語の単語データがロードされます
- 通知許可のダイアログが表示されたら許可してください（リマインダー機能用）

## Quick Verification

### 単語学習機能

1. ホーム画面で「単語帳」をタップ
2. 単語リストが表示されることを確認
3. 任意の単語をタップして詳細画面へ
4. 意味、例文が表示されることを確認
5. 発音ボタン（🔊）をタップして音声再生を確認

### クイズ機能

1. ホーム画面で「クイズ」をタップ
2. 「開始」をタップ
3. 問題に回答し、正解/不正解のフィードバックを確認
4. 終了後、スコアと間違えた単語リストを確認

### 進捗確認

1. ホーム画面で「進捗」をタップ
2. 学習済み単語数/総単語数が表示されることを確認
3. 学習グラフが表示されることを確認

## Development Commands

### ビルド

```bash
xcodebuild -project PracEnglish.xcodeproj \
  -scheme PracEnglish \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  build
```

### テスト実行

```bash
xcodebuild -project PracEnglish.xcodeproj \
  -scheme PracEnglish \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  test
```

### Clean ビルド

```bash
xcodebuild -project PracEnglish.xcodeproj \
  -scheme PracEnglish \
  clean
```

## Project Structure

```
PracEnglish/
├── PracEnglish.xcodeproj/    # Xcode プロジェクト
├── PracEnglish/
│   ├── App/                  # アプリエントリーポイント
│   ├── Models/               # データモデル
│   ├── Views/                # SwiftUI ビュー
│   ├── ViewModels/           # ビューモデル
│   ├── Services/             # ビジネスロジック
│   └── Data/                 # 静的データ (words.json)
└── PracEnglishTests/         # ユニットテスト
```

## Key Files

| ファイル | 説明 |
|---------|------|
| `PracEnglishApp.swift` | アプリのエントリーポイント |
| `ContentView.swift` | メインナビゲーション |
| `Word.swift` | 単語データモデル |
| `LearningProgress.swift` | 学習進捗モデル（SwiftData） |
| `words.json` | 単語データ（2000+語） |
| `TTSService.swift` | 音声合成サービス |

## Troubleshooting

### 音声が再生されない

1. デバイスがミュートになっていないか確認
2. 設定 > アクセシビリティ > 読み上げコンテンツ で英語音声がダウンロードされているか確認

### ビルドエラー

1. Xcode を最新版に更新
2. `Cmd + Shift + K` でクリーンビルド
3. DerivedData を削除: `rm -rf ~/Library/Developer/Xcode/DerivedData`

### SwiftData エラー

1. シミュレータのデータをリセット: Device > Erase All Content and Settings

## Next Steps

1. `/speckit.tasks` で実装タスクを生成
2. Phase 1 (単語学習) から実装開始
3. 各User Storyを順次実装
