import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            WordListView()
                .tabItem {
                    Label("単語帳", systemImage: "book.fill")
                }

            QuizView()
                .tabItem {
                    Label("クイズ", systemImage: "questionmark.circle.fill")
                }

            ListeningPracticeView()
                .tabItem {
                    Label("リスニング", systemImage: "ear.fill")
                }

            ProgressDashboardView()
                .tabItem {
                    Label("進捗", systemImage: "chart.bar.fill")
                }

            SettingsView()
                .tabItem {
                    Label("設定", systemImage: "gearshape.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
