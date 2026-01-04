# Feature Specification: English Learning App (英語学習アプリ)

**Feature Branch**: `001-english-learning-app`
**Created**: 2026-01-04
**Status**: Draft
**Input**: User description: "英語学習アプリ。単語帳は基礎的な単語を2000単語以上、全てに自動音声で発音確認ができ、例文と意味がわかるようになっている。それ以外でも英語学習に必要でより効率的に学習するための機能を豊富に揃えている。"

## Clarifications

### Session 2026-01-04

- Q: Target Platform → A: iOSのみ
- Q: User Account & Data Sync → A: アカウント不要 (ローカル保存のみ)
- Q: Audio Pronunciation Source → A: iOS標準TTS (AVSpeechSynthesizer)
- Q: Word Data Source → A: アプリにバンドル (内蔵データ)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - 単語学習 (Priority: P1)

ユーザーとして、基礎的な英単語を効率的に学習したい。単語の意味、例文、発音を確認しながら、自分のペースで語彙力を向上させることができる。

**Why this priority**: 単語帳機能はアプリのコア機能であり、2000語以上の単語データベースと音声・例文機能が明示的に要求されている。単語力は英語学習の基盤であり、最優先で実装すべき。

**Independent Test**: 単語一覧から任意の単語を選択し、意味・例文の表示と音声再生ができることを確認。学習進捗が保存されることを検証。

**Acceptance Scenarios**:

1. **Given** ユーザーが単語帳を開いた状態, **When** 任意の単語をタップ, **Then** 単語の意味、例文、発音再生ボタンが表示される
2. **Given** 単語詳細画面を表示中, **When** 発音ボタンをタップ, **Then** ネイティブ発音の音声が再生される
3. **Given** 単語詳細画面を表示中, **When** 「覚えた」ボタンをタップ, **Then** その単語が学習済みとしてマークされ、進捗が保存される
4. **Given** ユーザーがアプリを再起動, **When** 単語帳を開く, **Then** 前回の学習進捗が復元されている

---

### User Story 2 - 単語クイズ (Priority: P2)

ユーザーとして、学習した単語の理解度をクイズ形式でテストしたい。正解・不正解のフィードバックを受けながら、記憶を定着させることができる。

**Why this priority**: クイズ機能は単語学習の効果を高める重要な補助機能。単語帳が動作した後に実装することで、学習サイクルを完成させる。

**Independent Test**: クイズを開始し、問題に回答し、結果とフィードバックを確認できることを検証。

**Acceptance Scenarios**:

1. **Given** ユーザーがクイズモードを選択, **When** 開始ボタンをタップ, **Then** ランダムな単語問題が表示される
2. **Given** 問題が表示された状態, **When** 回答を選択, **Then** 正解/不正解のフィードバックが即座に表示される
3. **Given** クイズ終了時, **When** 結果画面が表示, **Then** 正答率と間違えた単語リストが確認できる

---

### User Story 3 - 学習進捗トラッキング (Priority: P3)

ユーザーとして、自分の学習進捗を可視化したい。どの程度の単語を習得したか、学習のペースを把握できる。

**Why this priority**: 進捗トラッキングはモチベーション維持に重要だが、基本的な学習機能が動作した後に追加する価値機能。

**Independent Test**: ダッシュボードで学習済み単語数、学習日数、目標達成率を確認できることを検証。

**Acceptance Scenarios**:

1. **Given** ユーザーがアプリを開いた状態, **When** 進捗画面を開く, **Then** 学習済み単語数/総単語数が表示される
2. **Given** 進捗画面を表示中, **When** 学習履歴を確認, **Then** 日別の学習単語数グラフが表示される

---

### User Story 4 - リスニング練習 (Priority: P4)

ユーザーとして、英語のリスニング力を向上させたい。音声を聞いて単語を識別する練習ができる。

**Why this priority**: リスニング機能は単語音声機能の拡張であり、効率的な学習を支援する追加機能。

**Independent Test**: 音声を再生し、聞き取った単語を選択/入力し、正誤判定を受けられることを検証。

**Acceptance Scenarios**:

1. **Given** ユーザーがリスニング練習を開始, **When** 音声が再生される, **Then** 選択肢または入力欄が表示される
2. **Given** 音声を聞いた後, **When** 回答を提出, **Then** 正解と自分の回答が比較表示される

---

### User Story 5 - 復習リマインダー (Priority: P5)

ユーザーとして、効果的なタイミングで復習リマインダーを受け取りたい。忘却曲線に基づいた復習で記憶を定着させる。

**Why this priority**: 復習リマインダーは学習効率を高める便利機能だが、基本機能が安定した後に実装する。

**Independent Test**: 設定した時間にリマインダー通知が届き、タップするとアプリの復習画面が開くことを確認。

**Acceptance Scenarios**:

1. **Given** ユーザーがリマインダーを有効化, **When** 設定した時刻になる, **Then** プッシュ通知が届く
2. **Given** 通知を受信, **When** 通知をタップ, **Then** 復習が必要な単語リストが表示される

---

### Edge Cases

- 音声再生中にデバイスがミュートの場合、ミュート解除を促すメッセージを表示
- iOS TTSの音声データが未ダウンロードの場合、設定画面への案内を表示
- 全単語を学習済みの場合、達成メッセージと復習モードへの誘導を表示
- クイズで同じ単語が連続出題されないよう、出題アルゴリズムで制御
- 学習データが破損した場合、バックアップからの復元またはリセットオプションを提供

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a vocabulary database of at least 2,000 basic English words
- **FR-002**: Each word MUST include Japanese meaning, at least one example sentence, and audio pronunciation
- **FR-003**: Users MUST be able to play audio pronunciation for any word with a single tap
- **FR-004**: System MUST track and persist user's learning progress across sessions
- **FR-005**: System MUST provide quiz functionality to test vocabulary retention
- **FR-006**: Users MUST be able to mark words as "learned" or "needs review"
- **FR-007**: System MUST display learning progress statistics (words learned, percentage complete)
- **FR-008**: System MUST provide listening practice mode using word audio
- **FR-009**: Users MUST be able to search and filter words by various criteria (alphabetical, category, learning status)
- **FR-010**: System MUST work fully offline (word data bundled in app, TTS available offline)
- **FR-011**: System MUST provide spaced repetition reminders for vocabulary review
- **FR-012**: Users MUST be able to customize daily learning goals and reminder settings

### Key Entities

- **Word (単語)**: English word, Japanese meaning(s), part of speech, pronunciation audio, example sentences, difficulty level, category/tags
- **Learning Progress (学習進捗)**: User-word relationship, learning status (new/learning/mastered), review count, last reviewed date, next review date
- **Quiz Session (クイズセッション)**: Question set, user answers, score, timestamp, incorrect words for review
- **User Settings (ユーザー設定)**: Daily goal, reminder time, notification preferences, audio autoplay settings

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Users can find and view any word's details (meaning, example, pronunciation) in under 3 seconds
- **SC-002**: 90% of users complete their first learning session within 5 minutes of app installation
- **SC-003**: Users who enable reminders show 40% higher weekly retention rate compared to those who don't
- **SC-004**: Average quiz completion rate is 80% or higher (users complete started quizzes)
- **SC-005**: Users can access all core vocabulary features offline immediately after app installation
- **SC-006**: 70% of active users complete at least 5 learning sessions per week
- **SC-007**: Audio pronunciation plays successfully 99% of the time (using iOS TTS, works offline)
- **SC-008**: Users can master (mark as learned) the full 2,000-word vocabulary within 6 months of regular use

## Assumptions

- Target users are Japanese speakers learning English (日本人の英語学習者)
- Word data (2000+ words with meanings, examples) bundled in app as static data
- Basic word list focuses on common English vocabulary suitable for beginners to intermediate learners
- Audio pronunciation uses iOS native TTS (AVSpeechSynthesizer) - works offline, no external API dependency
- iOS native app (iOS 15.0+ target)
- No user account required; all data stored locally on device (no cloud sync)
- Spaced repetition algorithm follows established patterns (similar to Anki/SuperMemo)
