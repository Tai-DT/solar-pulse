import Foundation
import SwiftData

@Model
final class HeartRateRecord {
    @Attribute(.unique) var id: UUID
    var bpm: Int
    var date: Date
    var rrIntervals: [Double]

    init(bpm: Int, date: Date = .now, rrIntervals: [Double] = []) {
        self.id = UUID()
        self.bpm = bpm
        self.date = date
        self.rrIntervals = rrIntervals
    }

    var zone: HeartRateZone { HeartRateZone.from(bpm: bpm) }

    var hrv: Double? {
        guard rrIntervals.count >= 2 else { return nil }
        let diffs = zip(rrIntervals.dropFirst(), rrIntervals).map { $0 - $1 }
        let squaredDiffs = diffs.map { $0 * $0 }
        let mean = squaredDiffs.reduce(0, +) / Double(squaredDiffs.count)
        return sqrt(mean)
    }

    var stressLevel: StressLevel {
        guard let hrv else { return .unknown }
        return StressLevel.from(hrv: hrv)
    }
}

enum HeartRateZone: String, CaseIterable {
    case resting, light, moderate, vigorous, peak

    var color: String {
        switch self {
        case .resting: return "blue"
        case .light: return "green"
        case .moderate: return "yellow"
        case .vigorous: return "orange"
        case .peak: return "red"
        }
    }

    var localizedName: String {
        switch self {
        case .resting: return L10n.zoneResting
        case .light: return L10n.zoneLight
        case .moderate: return L10n.zoneModerate
        case .vigorous: return L10n.zoneVigorous
        case .peak: return L10n.zonePeak
        }
    }

    var bpmRange: String {
        switch self {
        case .resting: return "< 60"
        case .light: return "60 - 100"
        case .moderate: return "100 - 140"
        case .vigorous: return "140 - 170"
        case .peak: return "> 170"
        }
    }

    static func from(bpm: Int) -> HeartRateZone {
        switch bpm {
        case ..<60: return .resting
        case 60..<100: return .light
        case 100..<140: return .moderate
        case 140..<170: return .vigorous
        default: return .peak
        }
    }
}

enum StressLevel: String {
    case low, normal, high, unknown

    var localizedName: String {
        switch self {
        case .low: return L10n.lowStress
        case .normal: return L10n.normalStress
        case .high: return L10n.highStress
        case .unknown: return "-"
        }
    }

    var symbolName: String {
        switch self {
        case .low: return "face.smiling"
        case .normal: return "face.dashed"
        case .high: return "exclamationmark.triangle.fill"
        case .unknown: return "questionmark.circle"
        }
    }

    static func from(hrv: Double) -> StressLevel {
        switch hrv {
        case 50...: return .low
        case 20..<50: return .normal
        default: return .high
        }
    }
}
