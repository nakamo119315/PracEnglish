# Tasks: English Learning App (英語学習アプリ)

**Input**: Design documents from `/specs/001-english-learning-app/`
**Prerequisites**: plan.md, spec.md, data-model.md, research.md, quickstart.md

**Tests**: Tests are NOT explicitly requested in the feature specification. Test tasks are omitted.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions

- **iOS App**: `PracEnglish/` at repository root
- **Tests**: `PracEnglishTests/` at repository root

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Verify Xcode project opens and builds in PracEnglish.xcodeproj
- [x] T002 [P] Configure SwiftData ModelContainer in PracEnglish/App/PracEnglishApp.swift
- [x] T003 [P] Setup TabView navigation structure in PracEnglish/App/ContentView.swift
- [ ] T004 [P] Add Assets.xcassets with app icon and accent color in PracEnglish/Resources/

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T005 Implement Word model with Codable in PracEnglish/Models/Word.swift
- [x] T006 [P] Implement LearningProgress SwiftData model in PracEnglish/Models/LearningProgress.swift
- [x] T007 [P] Implement UserSettings SwiftData model in PracEnglish/Models/UserSettings.swift
- [x] T008 Implement WordLoader service to load words.json in PracEnglish/Services/WordLoader.swift
- [x] T009 [P] Implement TTSService with AVSpeechSynthesizer in PracEnglish/Services/TTSService.swift
- [ ] T010 Prepare words.json with 2000+ vocabulary entries in PracEnglish/Data/words.json

**Checkpoint**: Foundation ready - user story implementation can now begin

---

## Phase 3: User Story 1 - 単語学習 (Priority: P1) 🎯 MVP

**Goal**: ユーザーが単語一覧から単語を選択し、意味・例文・発音を確認できる。学習進捗が保存される。

**Independent Test**: 単語一覧から任意の単語を選択し、意味・例文の表示と音声再生ができることを確認。アプリ再起動後も進捗が復元されることを検証。

### Implementation for User Story 1

- [x] T011 [P] [US1] Create WordRowView component in PracEnglish/Views/Vocabulary/WordListView.swift
- [x] T012 [P] [US1] Create StatusBadge component for learning status in PracEnglish/Views/Vocabulary/WordListView.swift
- [x] T013 [US1] Implement WordListView with search and category filter in PracEnglish/Views/Vocabulary/WordListView.swift
- [x] T014 [US1] Implement WordDetailView with meaning, examples display in PracEnglish/Views/Vocabulary/WordDetailView.swift
- [x] T015 [US1] Add TTS pronunciation button to WordDetailView in PracEnglish/Views/Vocabulary/WordDetailView.swift
- [x] T016 [US1] Add "覚えた" (learned) button with progress update in PracEnglish/Views/Vocabulary/WordDetailView.swift
- [x] T017 [US1] Implement VocabularyViewModel for state management in PracEnglish/ViewModels/VocabularyViewModel.swift
- [x] T018 [US1] Wire WordListView to TabView in PracEnglish/App/ContentView.swift

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently

---

## Phase 4: User Story 2 - 単語クイズ (Priority: P2)

**Goal**: ユーザーがクイズ形式で単語理解度をテストし、正解/不正解のフィードバックを受けられる。

**Independent Test**: クイズを開始し、問題に回答し、結果とフィードバックを確認できることを検証。

### Implementation for User Story 2

- [x] T019 [P] [US2] Implement QuizSession SwiftData model in PracEnglish/Models/QuizSession.swift
- [x] T020 [P] [US2] Implement QuizAnswer SwiftData model in PracEnglish/Models/QuizSession.swift
- [x] T021 [US2] Implement QuizView start screen in PracEnglish/Views/Quiz/QuizView.swift
- [x] T022 [US2] Implement quiz question display with options in PracEnglish/Views/Quiz/QuizView.swift
- [x] T023 [US2] Add answer selection with immediate feedback in PracEnglish/Views/Quiz/QuizView.swift
- [x] T024 [US2] Implement QuizResultView with score and incorrect words in PracEnglish/Views/Quiz/QuizResultView.swift
- [x] T025 [US2] Implement QuizViewModel for quiz logic in PracEnglish/ViewModels/QuizViewModel.swift
- [x] T026 [US2] Wire QuizView to TabView in PracEnglish/App/ContentView.swift

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently

---

## Phase 5: User Story 3 - 学習進捗トラッキング (Priority: P3)

**Goal**: ユーザーが学習進捗を可視化し、習得した単語数や学習ペースを把握できる。

**Independent Test**: ダッシュボードで学習済み単語数、総単語数、日別グラフを確認できることを検証。

### Implementation for User Story 3

- [x] T027 [P] [US3] Create StatCard component for progress stats in PracEnglish/Views/Progress/ProgressDashboardView.swift
- [x] T028 [US3] Implement progress circle with percentage in PracEnglish/Views/Progress/ProgressDashboardView.swift
- [x] T029 [US3] Implement status breakdown (mastered/learning/new) in PracEnglish/Views/Progress/ProgressDashboardView.swift
- [x] T030 [US3] Implement review-needed words list in PracEnglish/Views/Progress/ProgressDashboardView.swift
- [x] T031 [US3] Implement ProgressViewModel for statistics in PracEnglish/ViewModels/ProgressViewModel.swift
- [x] T032 [US3] Wire ProgressDashboardView to TabView in PracEnglish/App/ContentView.swift

**Checkpoint**: User Stories 1, 2, AND 3 should all work independently

---

## Phase 6: User Story 4 - リスニング練習 (Priority: P4)

**Goal**: ユーザーが音声を聞いて単語を識別する練習ができる。

**Independent Test**: 音声を再生し、聞き取った単語を選択し、正誤判定を受けられることを検証。

### Implementation for User Story 4

- [x] T033 [US4] Implement ListeningPracticeView with audio play button in PracEnglish/Views/Listening/ListeningPracticeView.swift
- [x] T034 [US4] Add answer options for listening quiz in PracEnglish/Views/Listening/ListeningPracticeView.swift
- [x] T035 [US4] Implement answer feedback and next question flow in PracEnglish/Views/Listening/ListeningPracticeView.swift
- [x] T036 [US4] Add listening practice to navigation (optional tab or menu) in PracEnglish/App/ContentView.swift

**Checkpoint**: User Stories 1, 2, 3, AND 4 should all work independently

---

## Phase 7: User Story 5 - 復習リマインダー (Priority: P5)

**Goal**: ユーザーが効果的なタイミングで復習リマインダーを受け取れる。

**Independent Test**: 設定した時間にリマインダー通知が届き、タップするとアプリが開くことを確認。

### Implementation for User Story 5

- [x] T037 [P] [US5] Implement SpacedRepetitionService with SM-2 algorithm in PracEnglish/Services/SpacedRepetitionService.swift
- [x] T038 [P] [US5] Implement NotificationService for local notifications in PracEnglish/Services/NotificationService.swift
- [x] T039 [US5] Implement SettingsView with daily goal stepper in PracEnglish/Views/Settings/SettingsView.swift
- [x] T040 [US5] Add reminder toggle and time picker to SettingsView in PracEnglish/Views/Settings/SettingsView.swift
- [x] T041 [US5] Add voice speed slider and audio settings in PracEnglish/Views/Settings/SettingsView.swift
- [x] T042 [US5] Implement DataManagementView for reset option in PracEnglish/Views/Settings/SettingsView.swift
- [x] T043 [US5] Implement SettingsViewModel for settings management in PracEnglish/ViewModels/SettingsViewModel.swift
- [x] T044 [US5] Wire SettingsView to TabView in PracEnglish/App/ContentView.swift
- [x] T045 [US5] Request notification permission on first launch in PracEnglish/App/PracEnglishApp.swift

**Checkpoint**: All user stories should now be independently functional

---

## Phase 8: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories

- [ ] T046 [P] Add edge case handling for muted device in TTS playback
- [ ] T047 [P] Add edge case handling for TTS voice not downloaded
- [ ] T048 [P] Add completion celebration when all words mastered
- [ ] T049 [P] Add quiz anti-repetition logic to avoid consecutive same words
- [ ] T050 Run quickstart.md validation to verify app builds and runs
- [ ] T051 Performance verification: word detail loads in <3 seconds
- [ ] T052 Prepare 2000+ word dataset for production (expand words.json)

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3-7)**: All depend on Foundational phase completion
  - User stories can proceed in priority order (P1 → P2 → P3 → P4 → P5)
  - Or in parallel if team capacity allows
- **Polish (Phase 8)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2) - No dependencies on other stories
- **User Story 2 (P2)**: Can start after Foundational (Phase 2) - Uses Word model from US1
- **User Story 3 (P3)**: Can start after Foundational (Phase 2) - Uses LearningProgress from foundation
- **User Story 4 (P4)**: Can start after Foundational (Phase 2) - Uses TTSService from foundation
- **User Story 5 (P5)**: Can start after Foundational (Phase 2) - Uses UserSettings from foundation

### Within Each User Story

- Models before ViewModels
- ViewModels before Views
- Views before TabView integration
- Core implementation before polish

### Parallel Opportunities

- All Setup tasks marked [P] can run in parallel
- All Foundational tasks marked [P] can run in parallel (within Phase 2)
- Once Foundational phase completes, user stories can start in parallel
- All tasks marked [P] within a story can run in parallel

---

## Parallel Example: Phase 2 Foundational

```bash
# Launch parallel foundational tasks:
Task: "Implement LearningProgress SwiftData model in PracEnglish/Models/LearningProgress.swift"
Task: "Implement UserSettings SwiftData model in PracEnglish/Models/UserSettings.swift"
Task: "Implement TTSService with AVSpeechSynthesizer in PracEnglish/Services/TTSService.swift"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational (CRITICAL - blocks all stories)
3. Complete Phase 3: User Story 1 (単語学習)
4. **STOP and VALIDATE**: Test vocabulary browsing, TTS playback, progress saving
5. Deploy/demo if ready - this is a functional MVP!

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add User Story 1 (単語学習) → Test independently → MVP!
3. Add User Story 2 (クイズ) → Test independently → Learning cycle complete
4. Add User Story 3 (進捗) → Test independently → Motivation features
5. Add User Story 4 (リスニング) → Test independently → Extended practice
6. Add User Story 5 (リマインダー) → Test independently → Full feature set
7. Each story adds value without breaking previous stories

---

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- Existing Swift files already created in `/speckit.plan` - verify and enhance as needed
