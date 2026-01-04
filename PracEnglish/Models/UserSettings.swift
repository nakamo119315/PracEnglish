import Foundation
import SwiftData

@Model
final class UserSettings {
    var dailyGoal: Int
    var reminderEnabled: Bool
    var reminderTime: Date
    var autoPlayAudio: Bool
    var voiceSpeed: Double

    init(
        dailyGoal: Int = 20,
        reminderEnabled: Bool = false,
        reminderTime: Date = Calendar.current.date(from: DateComponents(hour: 9, minute: 0)) ?? Date(),
        autoPlayAudio: Bool = true,
        voiceSpeed: Double = 1.0
    ) {
        self.dailyGoal = dailyGoal
        self.reminderEnabled = reminderEnabled
        self.reminderTime = reminderTime
        self.autoPlayAudio = autoPlayAudio
        self.voiceSpeed = voiceSpeed
    }

    static var `default`: UserSettings {
        UserSettings()
    }
}
