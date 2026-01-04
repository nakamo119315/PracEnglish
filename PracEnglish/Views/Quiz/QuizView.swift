import SwiftUI
import SwiftData

struct QuizView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var isQuizActive = false
    @State private var currentQuestion = 0
    @State private var selectedAnswer: String?
    @State private var showResult = false
    @State private var quizWords: [Word] = []
    @State private var correctAnswers: [String] = []
    @State private var incorrectWords: [Word] = []
    @State private var currentOptions: [String] = []

    private let questionCount = 10

    var body: some View {
        NavigationStack {
            if isQuizActive {
                quizContent
            } else if showResult {
                QuizResultView(
                    correctCount: correctAnswers.count,
                    totalCount: questionCount,
                    incorrectWords: incorrectWords,
                    onRetry: startQuiz,
                    onFinish: resetQuiz
                )
            } else {
                startView
            }
        }
    }

    private var startView: some View {
        VStack(spacing: 24) {
            Image(systemName: "questionmark.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text("単語クイズ")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("\(questionCount)問の単語クイズに挑戦しましょう")
                .foregroundStyle(.secondary)

            Button(action: startQuiz) {
                Label("開始", systemImage: "play.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal, 40)
        }
        .navigationTitle("クイズ")
    }

    private var quizContent: some View {
        VStack(spacing: 24) {
            // 進捗
            ProgressView(value: Double(currentQuestion), total: Double(questionCount))
                .padding(.horizontal)

            Text("問題 \(currentQuestion + 1) / \(questionCount)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if currentQuestion < quizWords.count {
                let word = quizWords[currentQuestion]

                // 問題
                VStack(spacing: 16) {
                    Text(word.english)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Button(action: { TTSService.shared.speak(word.english) }) {
                        Image(systemName: "speaker.wave.3.fill")
                            .font(.title2)
                    }
                }
                .padding(.vertical, 32)

                // 選択肢
                VStack(spacing: 12) {
                    ForEach(Array(currentOptions.enumerated()), id: \.offset) { index, option in
                        Button(action: { selectAnswer(option, correctAnswer: word.primaryMeaning) }) {
                            Text(option)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(buttonBackground(for: option, correctAnswer: word.primaryMeaning))
                                .foregroundStyle(buttonForeground(for: option, correctAnswer: word.primaryMeaning))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .disabled(selectedAnswer != nil)
                    }
                }
                .padding(.horizontal)

                Spacer()

                // 次へボタン
                if selectedAnswer != nil {
                    Button(action: nextQuestion) {
                        Text(currentQuestion < questionCount - 1 ? "次の問題" : "結果を見る")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.horizontal)
                }
            }
        }
        .padding(.vertical)
        .navigationTitle("クイズ")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func generateOptions(for word: Word) -> [String] {
        var options = [word.primaryMeaning]
        let allWords = WordLoader.shared.loadWords().filter { $0.id != word.id }
        let shuffled = allWords.shuffled()

        for w in shuffled {
            if options.count >= 4 { break }
            if !options.contains(w.primaryMeaning) {
                options.append(w.primaryMeaning)
            }
        }

        return options.shuffled()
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

    private func startQuiz() {
        quizWords = WordLoader.shared.loadWords().shuffled().prefix(questionCount).map { $0 }
        currentQuestion = 0
        selectedAnswer = nil
        correctAnswers = []
        incorrectWords = []
        isQuizActive = true
        showResult = false
        if !quizWords.isEmpty {
            currentOptions = generateOptions(for: quizWords[0])
        }
    }

    private func selectAnswer(_ answer: String, correctAnswer: String) {
        selectedAnswer = answer
        if answer == correctAnswer {
            correctAnswers.append(answer)
        } else {
            incorrectWords.append(quizWords[currentQuestion])
        }
    }

    private func nextQuestion() {
        if currentQuestion < questionCount - 1 {
            currentQuestion += 1
            selectedAnswer = nil
            currentOptions = generateOptions(for: quizWords[currentQuestion])
        } else {
            isQuizActive = false
            showResult = true
        }
    }

    private func resetQuiz() {
        isQuizActive = false
        showResult = false
    }
}

#Preview {
    QuizView()
        .modelContainer(for: QuizSession.self, inMemory: true)
}
