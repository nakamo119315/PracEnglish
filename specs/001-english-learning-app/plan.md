# Implementation Plan: English Learning App (英語学習アプリ)

**Branch**: `001-english-learning-app` | **Date**: 2026-01-04 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/001-english-learning-app/spec.md`

## Summary

iOS向け英語学習アプリを開発する。2000語以上の基礎英単語を収録し、各単語には日本語の意味、例文、iOS標準TTSによる発音機能を提供する。学習進捗のトラッキング、クイズ機能、リスニング練習、復習リマインダーを含む。完全オフライン動作（アカウント不要、データはローカル保存）。SwiftUIを使用したモダンなiOSアプリとして実装する。

## Technical Context

**Language/Version**: Swift 5.9+
**Primary Dependencies**: SwiftUI, AVFoundation (TTS), SwiftData (persistence)
**Storage**: SwiftData (ローカル永続化)
**Testing**: XCTest, Swift Testing
**Target Platform**: iOS 15.0+
**Project Type**: mobile (iOS single app)
**Performance Goals**: 単語詳細表示 <3秒、60fps UI
**Constraints**: 完全オフライン動作、アカウント不要
**Scale/Scope**: 2000+単語、単一ユーザー、5画面程度

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

### I. Simplicity (シンプルさ) - ✅ PASS

| Principle | Status | Evidence |
|-----------|--------|----------|
| 最小限の複雑さ | ✅ | SwiftUI + SwiftData のみ、外部依存なし |
| 不要な抽象化なし | ✅ | 標準的なMVVM、過剰なレイヤーなし |
| 単一責任原則 | ✅ | 機能ごとにViewとViewModel分離 |
| YAGNI | ✅ | アカウント機能、クラウド同期は除外 |
| 依存関係最小 | ✅ | Apple純正フレームワークのみ |

### II. Consistency (整合性) - ✅ PASS

| Principle | Status | Evidence |
|-----------|--------|----------|
| 命名規則統一 | ✅ | Swift標準命名規則に準拠 |
| ファイル構成パターン | ✅ | Feature-based structure |
| エラーハンドリング一貫性 | ✅ | Result型 + SwiftUI alert pattern |
| スタイル統一 | ✅ | SwiftUI declarative pattern |

## Project Structure

### Documentation (this feature)

```text
specs/001-english-learning-app/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output (N/A - no API)
└── tasks.md             # Phase 2 output (/speckit.tasks command)
```

### Source Code (repository root)

```text
PracEnglish/
├── PracEnglish.xcodeproj/
├── PracEnglish/
│   ├── App/
│   │   ├── PracEnglishApp.swift
│   │   └── ContentView.swift
│   ├── Models/
│   │   ├── Word.swift
│   │   ├── LearningProgress.swift
│   │   ├── QuizSession.swift
│   │   └── UserSettings.swift
│   ├── Views/
│   │   ├── Vocabulary/
│   │   │   ├── WordListView.swift
│   │   │   └── WordDetailView.swift
│   │   ├── Quiz/
│   │   │   ├── QuizView.swift
│   │   │   └── QuizResultView.swift
│   │   ├── Progress/
│   │   │   └── ProgressDashboardView.swift
│   │   ├── Listening/
│   │   │   └── ListeningPracticeView.swift
│   │   └── Settings/
│   │       └── SettingsView.swift
│   ├── ViewModels/
│   │   ├── VocabularyViewModel.swift
│   │   ├── QuizViewModel.swift
│   │   ├── ProgressViewModel.swift
│   │   └── SettingsViewModel.swift
│   ├── Services/
│   │   ├── TTSService.swift
│   │   ├── SpacedRepetitionService.swift
│   │   └── NotificationService.swift
│   ├── Data/
│   │   └── words.json
│   ├── Resources/
│   │   └── Assets.xcassets/
│   └── Preview Content/
└── PracEnglishTests/
    ├── ModelTests/
    ├── ViewModelTests/
    └── ServiceTests/
```

**Structure Decision**: iOS single app structure with Feature-based organization. SwiftUIのMVVMパターンを採用し、Views/ViewModels/Models/Servicesで分離。シンプルさを維持しつつ、機能ごとにフォルダ分割。

## Complexity Tracking

> No violations - design adheres to Constitution principles.

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| (none)    | -          | -                                   |
