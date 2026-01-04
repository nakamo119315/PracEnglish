import SwiftUI
import SwiftData

struct ListeningPracticeView: View {
    @State private var currentWord: Word?
    @State private var options: [String] = []
    @State private var selectedAnswer: String?
    @State private var showAnswer = false
    @State private var correctCount = 0
    @State private var totalCount = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                // スコア
                HStack {
                    Text("正解: \(correctCount)/\(totalCount)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .padding(.horizontal)

                Spacer()

                // 音声再生ボタン
                VStack(spacing: 16) {
                    Button(action: playCurrentWord) {
                        Image(systemName: "speaker.wave.3.fill")
                            .font(.system(size: 60))
                            .foregroundStyle(.blue)
                    }

                    Text("タップして発音を聞く")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                // 選択肢
                if let word = currentWord {
                    VStack(spacing: 12) {
                        ForEach(options, id: \.self) { option in
                            Button(action: { selectAnswer(option, correctAnswer: word.english) }) {
                                Text(option)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(buttonBackground(for: option, correctAnswer: word.english))
                                    .foregroundStyle(buttonForeground(for: option, correctAnswer: word.english))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .disabled(selectedAnswer != nil)
                        }
                    }
                    .padding(.horizontal)

                    // 次へボタン
                    if showAnswer {
                        VStack(spacing: 8) {
                            Text("正解: \(word.english)")
                                .font(.headline)
                            Text(word.primaryMeaning)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding()

                        Button(action: nextQuestion) {
                            Text("次の問題")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                        .buttonStyle(.borderedProminent)
                        .padding(.horizontal)
                    }
                }

                Spacer()
            }
            .padding(.vertical)
            .navigationTitle("リスニング練習")
            .onAppear(perform: loadQuestion)
        }
    }

    private func loadQuestion() {
        let words = WordLoader.shared.loadWords()
        guard !words.isEmpty else { return }

        currentWord = words.randomElement()
        selectedAnswer = nil
        showAnswer = false

        if let word = currentWord {
            var opts = [word.english]
            let others = words.filter { $0.id != word.id }.shuffled()

            for w in others {
                if opts.count >= 4 { break }
                if !opts.contains(w.english) {
                    opts.append(w.english)
                }
            }
            options = opts.shuffled()
        }
    }

    private func playCurrentWord() {
        guard let word = currentWord else { return }
        TTSService.shared.speak(word.english)
    }

    private func selectAnswer(_ answer: String, correctAnswer: String) {
        selectedAnswer = answer
        showAnswer = true
        totalCount += 1

        if answer == correctAnswer {
            correctCount += 1
        }
    }

    private func nextQuestion() {
        loadQuestion()
    }

    private func buttonBackground(for option: String, correctAnswer: String) -> Color {
        guard let selected = selectedAnswer else {
            return Color(.systemGray5)
        }
        if option == correctAnswer {
            return .green
        }
        if option == selected {
            return .red
        }
        return Color(.systemGray5)
    }

    private func buttonForeground(for option: String, correctAnswer: String) -> Color {
        guard let selected = selectedAnswer else {
            return .primary
        }
        if option == correctAnswer || option == selected {
            return .white
        }
        return .primary
    }
}

#Preview {
    ListeningPracticeView()
}
