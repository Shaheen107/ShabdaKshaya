

import Foundation
import SwiftUI
import Combine

// ======================================================
// MARK: - 1️⃣ Silence Session Log
// ======================================================
struct SilenceSessionEntry: Identifiable, Codable {
    var id = UUID()
    
    // Context
    var sessionDate: String
    var soundSource: String              // Bell, Mantra, Conch, Chant
    var soundDurationSeconds: Double
    var location: String
    var environmentType: String          // Temple, Home, Nature
    
    // Silence Metrics
    var silenceDurationSeconds: Double
    var silenceContinuityScore: Double   // 0–10 (unbroken silence quality)
    var mindEchoIntensityScore: Double   // 0–10
    var auditoryResidueType: String      // Ringing, hum, vibration, none
    
    // Inner Perception
    var innerSoundPerception: String     // Nada, hum, void, stillness
    var spatialAwarenessShift: String    // Expanded, localized, neutral
    var attentionDropOffSeconds: Double
    
    // Calm Decay
    var calmDecayPattern: String         // Sudden, gradual, layered
    var timeToMentalStillnessSeconds: Double
    
    // Notes
    var postureUsed: String
    var breathingPattern: String
    var remarks: String
}

// ======================================================
// MARK: - 2️⃣ Auditory Residue Analysis
// ======================================================
struct AuditoryResidueEntry: Identifiable, Codable {
    var id = UUID()
    
    var observationDate: String
    var priorSoundSource: String
    var residueType: String              // Ringing, vibration, pressure
    var perceivedLocation: String        // Head, chest, space
    
    var intensityLevel: Double           // 0–10
    var fadeOutDurationSeconds: Double
    var clarityDisturbanceScore: Double  // 0–10
    
    var emotionalEffect: String
    var mentalSharpnessAfter: String
    var remarks: String
}

// ======================================================
// MARK: - 3️⃣ Inner Silence Depth Log
// ======================================================
struct InnerSilenceDepthEntry: Identifiable, Codable {
    var id = UUID()
    
    var logDate: String
    var preSoundMentalState: String
    var postSilenceMentalState: String
    
    var silenceDepthScore: Double        // 0–10
    var breathStillnessScore: Double     // 0–10
    var bodyStillnessScore: Double       // 0–10
    
    var attentionStabilitySeconds: Double
    var perceivedTimelessness: Bool
    var senseOfSelfDissolution: Bool
    
    var innerNotes: String
}

// ======================================================
// MARK: - 4️⃣ Silence Archive Summary
// ======================================================
struct SilenceArchiveEntry: Identifiable, Codable {
    var id = UUID()
    
    var archivePeriod: String
    var startDate: String
    var endDate: String
    
    var totalSessions: Int
    var avgSilenceDurationSeconds: Double
    var avgMindEchoScore: Double
    var avgSilenceDepthScore: Double
    
    var dominantSoundSource: String
    var dominantInnerSound: String
    var mostEffectiveEnvironment: String
    
    var keyInsights: String
    var archivedDate: String
    var remarks: String
}

// ======================================================
// MARK: - Date Helpers
// ======================================================
func nsFmtDate(_ d: Date) -> String {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.string(from: d)
}

// ======================================================
// MARK: - 1️⃣ Silence Session Manager
// ======================================================
class SilenceSessionManager: ObservableObject {
    @Published var entries: [SilenceSessionEntry] = [] {
        didSet { save() }
    }
    private let key = "NS_SilenceSession"
    
    init() {
        load()
        if entries.isEmpty { seed() }
    }
    
    func addItem(_ item: SilenceSessionEntry) { entries.append(item) }
    func updateItem(_ item: SilenceSessionEntry) {
        if let i = entries.firstIndex(where: {$0.id == item.id}) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func load() {
        guard let d = UserDefaults.standard.data(forKey: key),
              let v = try? JSONDecoder().decode([SilenceSessionEntry].self, from: d) else { return }
        entries = v
    }
    private func save() {
        guard let d = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(d, forKey: key)
    }
    
    private func seed() {
        entries = [
            SilenceSessionEntry(
                sessionDate: "2025-03-01",
                soundSource: "Temple Bell",
                soundDurationSeconds: 4,
                location: "Inner Sanctum",
                environmentType: "Temple",
                silenceDurationSeconds: 112,
                silenceContinuityScore: 8.4,
                mindEchoIntensityScore: 5.2,
                auditoryResidueType: "Ringing",
                innerSoundPerception: "Subtle hum",
                spatialAwarenessShift: "Expanded",
                attentionDropOffSeconds: 78,
                calmDecayPattern: "Gradual",
                timeToMentalStillnessSeconds: 35,
                postureUsed: "Padmasana",
                breathingPattern: "Natural",
                remarks: "Silence felt wide and stable"
            ),
            SilenceSessionEntry(
                sessionDate: "2025-03-05",
                soundSource: "Mantra Chant",
                soundDurationSeconds: 96,
                location: "Meditation Room",
                environmentType: "Indoor",
                silenceDurationSeconds: 145,
                silenceContinuityScore: 9.1,
                mindEchoIntensityScore: 3.8,
                auditoryResidueType: "None",
                innerSoundPerception: "Stillness",
                spatialAwarenessShift: "Neutral",
                attentionDropOffSeconds: 120,
                calmDecayPattern: "Sudden",
                timeToMentalStillnessSeconds: 22,
                postureUsed: "Sukhasana",
                breathingPattern: "Slow",
                remarks: "Deep silence entered quickly"
            )
        ]
    }
}

// ======================================================
// MARK: - 2️⃣ Auditory Residue Manager
// ======================================================
class AuditoryResidueManager: ObservableObject {
    @Published var entries: [AuditoryResidueEntry] = [] {
        didSet { save() }
    }
    private let key = "NS_AuditoryResidue"
    
    init() {
        load()
        if entries.isEmpty { seed() }
    }
    
    func addItem(_ item: AuditoryResidueEntry) { entries.append(item) }
    func updateItem(_ item: AuditoryResidueEntry) {
        if let i = entries.firstIndex(where: {$0.id == item.id}) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func load() {
        guard let d = UserDefaults.standard.data(forKey: key),
              let v = try? JSONDecoder().decode([AuditoryResidueEntry].self, from: d) else { return }
        entries = v
    }
    private func save() {
        guard let d = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(d, forKey: key)
    }
    
    private func seed() {
        entries = [
            AuditoryResidueEntry(
                observationDate: "2025-03-01",
                priorSoundSource: "Temple Bell",
                residueType: "Ringing",
                perceivedLocation: "Head center",
                intensityLevel: 5.6,
                fadeOutDurationSeconds: 41,
                clarityDisturbanceScore: 2.5,
                emotionalEffect: "Calming",
                mentalSharpnessAfter: "Improved",
                remarks: "Smooth decay"
            ),
            AuditoryResidueEntry(
                observationDate: "2025-03-05",
                priorSoundSource: "Mantra Chant",
                residueType: "Vibration",
                perceivedLocation: "Chest",
                intensityLevel: 3.1,
                fadeOutDurationSeconds: 24,
                clarityDisturbanceScore: 1.2,
                emotionalEffect: "Grounding",
                mentalSharpnessAfter: "Clear",
                remarks: "Barely noticeable"
            )
        ]
    }
}

// ======================================================
// MARK: - 3️⃣ Inner Silence Depth Manager
// ======================================================
class InnerSilenceDepthManager: ObservableObject {
    @Published var entries: [InnerSilenceDepthEntry] = [] {
        didSet { save() }
    }
    private let key = "NS_InnerSilenceDepth"
    
    init() {
        load()
        if entries.isEmpty { seed() }
    }
    
    func addItem(_ item: InnerSilenceDepthEntry) { entries.append(item) }
    func updateItem(_ item: InnerSilenceDepthEntry) {
        if let i = entries.firstIndex(where: {$0.id == item.id}) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func load() {
        guard let d = UserDefaults.standard.data(forKey: key),
              let v = try? JSONDecoder().decode([InnerSilenceDepthEntry].self, from: d) else { return }
        entries = v
    }
    private func save() {
        guard let d = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(d, forKey: key)
    }
    
    private func seed() {
        entries = [
            InnerSilenceDepthEntry(
                logDate: "2025-03-01",
                preSoundMentalState: "Restless",
                postSilenceMentalState: "Clear",
                silenceDepthScore: 8.1,
                breathStillnessScore: 7.0,
                bodyStillnessScore: 6.8,
                attentionStabilitySeconds: 95,
                perceivedTimelessness: false,
                senseOfSelfDissolution: false,
                innerNotes: "Mind settled layer by layer"
            ),
            InnerSilenceDepthEntry(
                logDate: "2025-03-05",
                preSoundMentalState: "Neutral",
                postSilenceMentalState: "Deeply still",
                silenceDepthScore: 9.4,
                breathStillnessScore: 8.9,
                bodyStillnessScore: 8.5,
                attentionStabilitySeconds: 150,
                perceivedTimelessness: true,
                senseOfSelfDissolution: true,
                innerNotes: "Silence felt boundless"
            )
        ]
    }
}

// ======================================================
// MARK: - 4️⃣ Silence Archive Manager
// ======================================================
class SilenceArchiveManager: ObservableObject {
    @Published var entries: [SilenceArchiveEntry] = [] {
        didSet { save() }
    }
    private let key = "NS_SilenceArchive"
    
    init() {
        load()
        if entries.isEmpty { seed() }
    }
    
    func addItem(_ item: SilenceArchiveEntry) { entries.append(item) }
    func updateItem(_ item: SilenceArchiveEntry) {
        if let i = entries.firstIndex(where: {$0.id == item.id}) { entries[i] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func load() {
        guard let d = UserDefaults.standard.data(forKey: key),
              let v = try? JSONDecoder().decode([SilenceArchiveEntry].self, from: d) else { return }
        entries = v
    }
    private func save() {
        guard let d = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(d, forKey: key)
    }
    
    private func seed() {
        entries = [
            SilenceArchiveEntry(
                archivePeriod: "March 2025",
                startDate: "2025-03-01",
                endDate: "2025-03-10",
                totalSessions: 6,
                avgSilenceDurationSeconds: 128,
                avgMindEchoScore: 4.5,
                avgSilenceDepthScore: 8.7,
                dominantSoundSource: "Mantra Chant",
                dominantInnerSound: "Stillness",
                mostEffectiveEnvironment: "Temple",
                keyInsights: "Longer silence followed mantra than bells",
                archivedDate: "2025-03-10",
                remarks: "Overall clarity improved"
            )
        ]
    }
}
