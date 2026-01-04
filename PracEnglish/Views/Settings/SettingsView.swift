import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var settingsList: [UserSettings]

    private var settings: UserSettings {
        settingsList.first ?? UserSettings.default
    }

    @State private var dailyGoal: Int = 20
    @State private var reminderEnabled: Bool = false
    @State private var reminderTime: Date = Date()
    @State private var autoPlayAudio: Bool = true
    @State private var voiceSpeed: Double = 1.0

    var body: some View {
        NavigationStack {
            Form {
                Section("学習目標") {
                    Stepper("1日の目標: \(dailyGoal)単語", value: $dailyGoal, in: 5...100, step: 5)
                        .onChange(of: dailyGoal) { _, newValue in
                            updateSettings { $0.dailyGoal = newValue }
                        }
                }

                Section("リマインダー") {
                    Toggle("復習リマインダー", isOn: $reminderEnabled)
                        .onChange(of: reminderEnabled) { _, newValue in
                            updateSettings { $0.reminderEnabled = newValue }
                            NotificationService.shared.scheduleReminder(at: reminderTime, enabled: newValue)
                        }

                    if reminderEnabled {
                        DatePicker("通知時刻", selection: $reminderTime, displayedComponents: .hourAndMinute)
                            .onChange(of: reminderTime) { _, newValue in
                                updateSettings { $0.reminderTime = newValue }
                                NotificationService.shared.scheduleReminder(at: newValue, enabled: reminderEnabled)
                            }
                    }
                }

                Section("音声") {
                    Toggle("自動再生", isOn: $autoPlayAudio)
                        .onChange(of: autoPlayAudio) { _, newValue in
                            updateSettings { $0.autoPlayAudio = newValue }
                        }

                    VStack(alignment: .leading) {
                        Text("読み上げ速度: \(String(format: "%.1f", voiceSpeed))x")
                        Slider(value: $voiceSpeed, in: 0.5...2.0, step: 0.1)
                            .onChange(of: voiceSpeed) { _, newValue in
                                updateSettings { $0.voiceSpeed = newValue }
                            }
                    }

                    Button("テスト再生") {
                        TTSService.shared.speak("Hello, this is a test.", speed: voiceSpeed)
                    }
                }

                Section("データ") {
                    NavigationLink {
                        DataManagementView()
                    } label: {
                        Text("データ管理")
                    }
                }

                Section("アプリ情報") {
                    HStack {
                        Text("バージョン")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("設定")
            .onAppear(perform: loadSettings)
        }
    }

    private func loadSettings() {
        if settingsList.isEmpty {
            let newSettings = UserSettings.default
            modelContext.insert(newSettings)
        }

        dailyGoal = settings.dailyGoal
        reminderEnabled = settings.reminderEnabled
        reminderTime = settings.reminderTime
        autoPlayAudio = settings.autoPlayAudio
        voiceSpeed = settings.voiceSpeed
    }

    private func updateSettings(_ update: (UserSettings) -> Void) {
        if settingsList.isEmpty {
            let newSettings = UserSettings.default
            modelContext.insert(newSettings)
            update(newSettings)
        } else {
            update(settings)
        }
    }
}

struct DataManagementView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var progresses: [LearningProgress]
    @Query private var sessions: [QuizSession]
    @State private var showResetAlert = false

    var body: some View {
        Form {
            Section("統計") {
                HStack {
                    Text("学習済み単語")
                    Spacer()
                    Text("\(progresses.count)")
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("クイズセッション")
                    Spacer()
                    Text("\(sessions.count)")
                        .foregroundStyle(.secondary)
                }
            }

            Section {
                Button("学習データをリセット", role: .destructive) {
                    showResetAlert = true
                }
            }
        }
        .navigationTitle("データ管理")
        .alert("学習データをリセット", isPresented: $showResetAlert) {
            Button("キャンセル", role: .cancel) {}
            Button("リセット", role: .destructive) {
                resetAllData()
            }
        } message: {
            Text("すべての学習進捗とクイズ履歴が削除されます。この操作は取り消せません。")
        }
    }

    private func resetAllData() {
        for progress in progresses {
            modelContext.delete(progress)
        }
        for session in sessions {
            modelContext.delete(session)
        }
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: UserSettings.self, inMemory: true)
}
