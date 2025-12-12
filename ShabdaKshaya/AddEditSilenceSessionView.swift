
import SwiftUI

// ======================================================
// MARK: - 1️⃣ Add/Edit Silence Session
// ======================================================
struct AddEditSilenceSessionView: View {
    @EnvironmentObject var appData: SilenceSessionManager
    @Environment(\.presentationMode) var pm
    
    let entryToEdit: SilenceSessionEntry?
    
    @State private var sessionDate = Date()
    @State private var soundSource = ""
    @State private var soundDurationSeconds = ""
    @State private var location = ""
    @State private var environmentType = ""
    
    @State private var silenceDurationSeconds = ""
    @State private var silenceContinuityScore = ""
    @State private var mindEchoIntensityScore = ""
    @State private var auditoryResidueType = ""
    
    @State private var innerSoundPerception = ""
    @State private var spatialAwarenessShift = ""
    @State private var attentionDropOffSeconds = ""
    
    @State private var calmDecayPattern = ""
    @State private var timeToMentalStillnessSeconds = ""
    
    @State private var postureUsed = ""
    @State private var breathingPattern = ""
    @State private var remarks = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Context")) {
                    DatePicker("Session Date", selection: $sessionDate, displayedComponents: .date)
                    TextField("Sound Source", text: $soundSource)
                    TextField("Sound Duration (sec)", text: $soundDurationSeconds)
                        .keyboardType(.decimalPad)
                    TextField("Location", text: $location)
                    TextField("Environment Type", text: $environmentType)
                }
                
                Section(header: Text("Silence Metrics")) {
                    TextField("Silence Duration (sec)", text: $silenceDurationSeconds)
                        .keyboardType(.decimalPad)
                    TextField("Silence Continuity Score", text: $silenceContinuityScore)
                        .keyboardType(.decimalPad)
                    TextField("Mind Echo Intensity", text: $mindEchoIntensityScore)
                        .keyboardType(.decimalPad)
                    TextField("Auditory Residue Type", text: $auditoryResidueType)
                }
                
                Section(header: Text("Inner Perception")) {
                    TextField("Inner Sound Perception", text: $innerSoundPerception)
                    TextField("Spatial Awareness Shift", text: $spatialAwarenessShift)
                    TextField("Attention Drop-off (sec)", text: $attentionDropOffSeconds)
                        .keyboardType(.decimalPad)
                }
                
                Section(header: Text("Calm Decay")) {
                    TextField("Calm Decay Pattern", text: $calmDecayPattern)
                    TextField("Time to Mental Stillness (sec)", text: $timeToMentalStillnessSeconds)
                        .keyboardType(.decimalPad)
                }
                
                Section(header: Text("Notes")) {
                    TextField("Posture Used", text: $postureUsed)
                    TextField("Breathing Pattern", text: $breathingPattern)
                    TextField("Remarks", text: $remarks)
                }
            }
            .navigationTitle(entryToEdit == nil ? "Add Silence Session" : "Edit Silence Session")
            .navigationBarItems(
                leading: Button("Cancel") { pm.wrappedValue.dismiss() },
                trailing: Button("Save") { save() }
            )
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        sessionDate = nsParseDate(e.sessionDate)
        soundSource = e.soundSource
        soundDurationSeconds = String(e.soundDurationSeconds)
        location = e.location
        environmentType = e.environmentType
        silenceDurationSeconds = String(e.silenceDurationSeconds)
        silenceContinuityScore = String(e.silenceContinuityScore)
        mindEchoIntensityScore = String(e.mindEchoIntensityScore)
        auditoryResidueType = e.auditoryResidueType
        innerSoundPerception = e.innerSoundPerception
        spatialAwarenessShift = e.spatialAwarenessShift
        attentionDropOffSeconds = String(e.attentionDropOffSeconds)
        calmDecayPattern = e.calmDecayPattern
        timeToMentalStillnessSeconds = String(e.timeToMentalStillnessSeconds)
        postureUsed = e.postureUsed
        breathingPattern = e.breathingPattern
        remarks = e.remarks
    }
    
    private func save() {
        let new = SilenceSessionEntry(
            sessionDate: nsFmtDate(sessionDate),
            soundSource: soundSource,
            soundDurationSeconds: Double(soundDurationSeconds) ?? 0,
            location: location,
            environmentType: environmentType,
            silenceDurationSeconds: Double(silenceDurationSeconds) ?? 0,
            silenceContinuityScore: Double(silenceContinuityScore) ?? 0,
            mindEchoIntensityScore: Double(mindEchoIntensityScore) ?? 0,
            auditoryResidueType: auditoryResidueType,
            innerSoundPerception: innerSoundPerception,
            spatialAwarenessShift: spatialAwarenessShift,
            attentionDropOffSeconds: Double(attentionDropOffSeconds) ?? 0,
            calmDecayPattern: calmDecayPattern,
            timeToMentalStillnessSeconds: Double(timeToMentalStillnessSeconds) ?? 0,
            postureUsed: postureUsed,
            breathingPattern: breathingPattern,
            remarks: remarks
        )
        
        if let existing = entryToEdit {
            var upd = new
            upd.id = existing.id
            appData.updateItem(upd)
        } else {
            appData.addItem(new)
        }
        pm.wrappedValue.dismiss()
    }
}

// ======================================================
// MARK: - 2️⃣ Add/Edit Auditory Residue
// ======================================================
struct AddEditAuditoryResidueView: View {
    @EnvironmentObject var appData: AuditoryResidueManager
    @Environment(\.presentationMode) var pm
    
    let entryToEdit: AuditoryResidueEntry?
    
    @State private var observationDate = Date()
    @State private var priorSoundSource = ""
    @State private var residueType = ""
    @State private var perceivedLocation = ""
    @State private var intensityLevel = ""
    @State private var fadeOutDurationSeconds = ""
    @State private var clarityDisturbanceScore = ""
    @State private var emotionalEffect = ""
    @State private var mentalSharpnessAfter = ""
    @State private var remarks = ""
    
    var body: some View {
        NavigationView {
            Form {
                DatePicker("Observation Date", selection: $observationDate, displayedComponents: .date)
                TextField("Prior Sound Source", text: $priorSoundSource)
                TextField("Residue Type", text: $residueType)
                TextField("Perceived Location", text: $perceivedLocation)
                TextField("Intensity Level", text: $intensityLevel).keyboardType(.decimalPad)
                TextField("Fade-out Duration (sec)", text: $fadeOutDurationSeconds).keyboardType(.decimalPad)
                TextField("Clarity Disturbance Score", text: $clarityDisturbanceScore).keyboardType(.decimalPad)
                TextField("Emotional Effect", text: $emotionalEffect)
                TextField("Mental Sharpness After", text: $mentalSharpnessAfter)
                TextField("Remarks", text: $remarks)
            }
            .navigationTitle(entryToEdit == nil ? "Add Residue Log" : "Edit Residue Log")
            .navigationBarItems(
                leading: Button("Cancel") { pm.wrappedValue.dismiss() },
                trailing: Button("Save") { save() }
            )
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        observationDate = nsParseDate(e.observationDate)
        priorSoundSource = e.priorSoundSource
        residueType = e.residueType
        perceivedLocation = e.perceivedLocation
        intensityLevel = String(e.intensityLevel)
        fadeOutDurationSeconds = String(e.fadeOutDurationSeconds)
        clarityDisturbanceScore = String(e.clarityDisturbanceScore)
        emotionalEffect = e.emotionalEffect
        mentalSharpnessAfter = e.mentalSharpnessAfter
        remarks = e.remarks
    }
    
    private func save() {
        let new = AuditoryResidueEntry(
            observationDate: nsFmtDate(observationDate),
            priorSoundSource: priorSoundSource,
            residueType: residueType,
            perceivedLocation: perceivedLocation,
            intensityLevel: Double(intensityLevel) ?? 0,
            fadeOutDurationSeconds: Double(fadeOutDurationSeconds) ?? 0,
            clarityDisturbanceScore: Double(clarityDisturbanceScore) ?? 0,
            emotionalEffect: emotionalEffect,
            mentalSharpnessAfter: mentalSharpnessAfter,
            remarks: remarks
        )
        
        if let existing = entryToEdit {
            var upd = new
            upd.id = existing.id
            appData.updateItem(upd)
        } else {
            appData.addItem(new)
        }
        pm.wrappedValue.dismiss()
    }
}

// ======================================================
// MARK: - 3️⃣ Add/Edit Inner Silence Depth
// ======================================================
struct AddEditInnerSilenceDepthView: View {
    @EnvironmentObject var appData: InnerSilenceDepthManager
    @Environment(\.presentationMode) var pm
    
    let entryToEdit: InnerSilenceDepthEntry?
    
    @State private var logDate = Date()
    @State private var preSoundMentalState = ""
    @State private var postSilenceMentalState = ""
    @State private var silenceDepthScore = ""
    @State private var breathStillnessScore = ""
    @State private var bodyStillnessScore = ""
    @State private var attentionStabilitySeconds = ""
    @State private var perceivedTimelessness = false
    @State private var senseOfSelfDissolution = false
    @State private var innerNotes = ""
    
    var body: some View {
        NavigationView {
            Form {
                DatePicker("Log Date", selection: $logDate, displayedComponents: .date)
                TextField("Pre-Sound Mental State", text: $preSoundMentalState)
                TextField("Post-Silence Mental State", text: $postSilenceMentalState)
                TextField("Silence Depth Score", text: $silenceDepthScore).keyboardType(.decimalPad)
                TextField("Breath Stillness Score", text: $breathStillnessScore).keyboardType(.decimalPad)
                TextField("Body Stillness Score", text: $bodyStillnessScore).keyboardType(.decimalPad)
                TextField("Attention Stability (sec)", text: $attentionStabilitySeconds).keyboardType(.decimalPad)
                Toggle("Perceived Timelessness", isOn: $perceivedTimelessness)
                Toggle("Sense of Self Dissolution", isOn: $senseOfSelfDissolution)
                TextField("Inner Notes", text: $innerNotes)
            }
            .navigationTitle(entryToEdit == nil ? "Add Silence Depth" : "Edit Silence Depth")
            .navigationBarItems(
                leading: Button("Cancel") { pm.wrappedValue.dismiss() },
                trailing: Button("Save") { save() }
            )
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        logDate = nsParseDate(e.logDate)
        preSoundMentalState = e.preSoundMentalState
        postSilenceMentalState = e.postSilenceMentalState
        silenceDepthScore = String(e.silenceDepthScore)
        breathStillnessScore = String(e.breathStillnessScore)
        bodyStillnessScore = String(e.bodyStillnessScore)
        attentionStabilitySeconds = String(e.attentionStabilitySeconds)
        perceivedTimelessness = e.perceivedTimelessness
        senseOfSelfDissolution = e.senseOfSelfDissolution
        innerNotes = e.innerNotes
    }
    
    private func save() {
        let new = InnerSilenceDepthEntry(
            logDate: nsFmtDate(logDate),
            preSoundMentalState: preSoundMentalState,
            postSilenceMentalState: postSilenceMentalState,
            silenceDepthScore: Double(silenceDepthScore) ?? 0,
            breathStillnessScore: Double(breathStillnessScore) ?? 0,
            bodyStillnessScore: Double(bodyStillnessScore) ?? 0,
            attentionStabilitySeconds: Double(attentionStabilitySeconds) ?? 0,
            perceivedTimelessness: perceivedTimelessness,
            senseOfSelfDissolution: senseOfSelfDissolution,
            innerNotes: innerNotes
        )
        
        if let existing = entryToEdit {
            var upd = new
            upd.id = existing.id
            appData.updateItem(upd)
        } else {
            appData.addItem(new)
        }
        pm.wrappedValue.dismiss()
    }
}

// ======================================================
// MARK: - 4️⃣ Add/Edit Silence Archive
// ======================================================
struct AddEditSilenceArchiveView: View {
    @EnvironmentObject var appData: SilenceArchiveManager
    @Environment(\.presentationMode) var pm
    
    let entryToEdit: SilenceArchiveEntry?
    
    @State private var archivePeriod = ""
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var totalSessions = ""
    @State private var avgSilenceDurationSeconds = ""
    @State private var avgMindEchoScore = ""
    @State private var avgSilenceDepthScore = ""
    @State private var dominantSoundSource = ""
    @State private var dominantInnerSound = ""
    @State private var mostEffectiveEnvironment = ""
    @State private var keyInsights = ""
    @State private var archivedDate = Date()
    @State private var remarks = ""
    
    var body: some View {
        NavigationView {
            Form {
                TextField("Archive Period", text: $archivePeriod)
                DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
                DatePicker("End Date", selection: $endDate, displayedComponents: .date)
                TextField("Total Sessions", text: $totalSessions).keyboardType(.numberPad)
                TextField("Avg Silence Duration (sec)", text: $avgSilenceDurationSeconds).keyboardType(.decimalPad)
                TextField("Avg Mind Echo Score", text: $avgMindEchoScore).keyboardType(.decimalPad)
                TextField("Avg Silence Depth Score", text: $avgSilenceDepthScore).keyboardType(.decimalPad)
                TextField("Dominant Sound Source", text: $dominantSoundSource)
                TextField("Dominant Inner Sound", text: $dominantInnerSound)
                TextField("Most Effective Environment", text: $mostEffectiveEnvironment)
                TextField("Key Insights", text: $keyInsights)
                DatePicker("Archived Date", selection: $archivedDate, displayedComponents: .date)
                TextField("Remarks", text: $remarks)
            }
            .navigationTitle(entryToEdit == nil ? "Add Archive" : "Edit Archive")
            .navigationBarItems(
                leading: Button("Cancel") { pm.wrappedValue.dismiss() },
                trailing: Button("Save") { save() }
            )
            .onAppear { populate() }
        }
    }
    
    private func populate() {
        guard let e = entryToEdit else { return }
        archivePeriod = e.archivePeriod
        startDate = nsParseDate(e.startDate)
        endDate = nsParseDate(e.endDate)
        totalSessions = String(e.totalSessions)
        avgSilenceDurationSeconds = String(e.avgSilenceDurationSeconds)
        avgMindEchoScore = String(e.avgMindEchoScore)
        avgSilenceDepthScore = String(e.avgSilenceDepthScore)
        dominantSoundSource = e.dominantSoundSource
        dominantInnerSound = e.dominantInnerSound
        mostEffectiveEnvironment = e.mostEffectiveEnvironment
        keyInsights = e.keyInsights
        archivedDate = nsParseDate(e.archivedDate)
        remarks = e.remarks
    }
    
    private func save() {
        let new = SilenceArchiveEntry(
            archivePeriod: archivePeriod,
            startDate: nsFmtDate(startDate),
            endDate: nsFmtDate(endDate),
            totalSessions: Int(totalSessions) ?? 0,
            avgSilenceDurationSeconds: Double(avgSilenceDurationSeconds) ?? 0,
            avgMindEchoScore: Double(avgMindEchoScore) ?? 0,
            avgSilenceDepthScore: Double(avgSilenceDepthScore) ?? 0,
            dominantSoundSource: dominantSoundSource,
            dominantInnerSound: dominantInnerSound,
            mostEffectiveEnvironment: mostEffectiveEnvironment,
            keyInsights: keyInsights,
            archivedDate: nsFmtDate(archivedDate),
            remarks: remarks
        )
        
        if let existing = entryToEdit {
            var upd = new
            upd.id = existing.id
            appData.updateItem(upd)
        } else {
            appData.addItem(new)
        }
        pm.wrappedValue.dismiss()
    }
}

func nsParseDate(_ s: String) -> Date {
    let f = DateFormatter()
    f.dateFormat = "yyyy-MM-dd"
    return f.date(from: s) ?? Date()
}
