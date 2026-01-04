import SwiftUI

struct QuizResultView: View {
    let correctCount: Int
    let totalCount: Int
    let incorrectWords: [Word]
    let onRetry: () -> Void
    let onFinish: () -> Void

    private var score: Double {
        guard totalCount > 0 else { return 0 }
        return Double(correctCount) / Double(totalCount) * 100
    }

    private var scoreColor: Color {
        switch score {
        case 80...100: return .green
        case 60..<80: return .orange
        default: return .red
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // スコア表示
                VStack(spacing: 16) {
                    Text("結果")
                        .font(.title2)
                        .fontWeight(.semibold)

                    ZStack {
                        Circle()
                            .stroke(Color(.systemGray5), lineWidth: 12)
                            .frame(width: 150, height: 150)

                        Circle()
                            .trim(from: 0, to: score / 100)
                            .stroke(scoreColor, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                            .frame(width: 150, height: 150)
                            .rotationEffect(.degrees(-90))

                        VStack {
                            Text("\(Int(score))%")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            Text("\(correctCount)/\(totalCount)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                // 間違えた単語
                if !incorrectWords.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("復習が必要な単語")
                            .font(.headline)

                        ForEach(incorrectWords) { word in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(word.english)
                                        .font(.body)
                                        .fontWeight(.medium)
                                    Text(word.primaryMeaning)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Button(action: { TTSService.shared.speak(word.english) }) {
                                    Image(systemName: "speaker.wave.2")
                                        .foregroundStyle(.blue)
                                }
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(.horizontal)
                }

                // ボタン
                VStack(spacing: 12) {
                    Button(action: onRetry) {
                        Label("もう一度", systemImage: "arrow.clockwise")
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.borderedProminent)

                    Button(action: onFinish) {
                        Text("終了")
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.bordered)
                }
                .padding(.horizontal)
            }
            .padding(.vertical, 32)
        }
        .navigationTitle("クイズ結果")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        QuizResultView(
            correctCount: 7,
            totalCount: 10,
            incorrectWords: [
                Word(id: "1", english: "apple", japanese: ["りんご"], partOfSpeech: .noun, examples: [], difficulty: 1, category: "food"),
                Word(id: "2", english: "banana", japanese: ["バナナ"], partOfSpeech: .noun, examples: [], difficulty: 1, category: "food")
            ],
            onRetry: {},
            onFinish: {}
        )
    }
}
