import SwiftUI

// ======================================================
// MARK: - Theme
// ======================================================
extension Color {
    static let nsBg = Color(red: 0.04, green: 0.05, blue: 0.07)
    static let nsCardOuter = Color(red: 0.09, green: 0.10, blue: 0.13)
    static let nsCardInner = Color(red: 0.12, green: 0.13, blue: 0.17)
    static let nsGlow = Color(red: 0.80, green: 0.84, blue: 0.96).opacity(0.35)
    static let nsAccent = Color(red: 0.88, green: 0.92, blue: 1.00)
    static let nsMuted = Color.white.opacity(0.55)
}

// ======================================================
// MARK: - Card Container
// ======================================================
struct SacredSilenceCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.nsGlow)
                .blur(radius: 32)
            
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.nsCardOuter)
            
            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: [Color.nsCardInner, Color.nsCardOuter],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .padding(2)
            
            content.padding(22)
        }
        .shadow(color: .black.opacity(0.75), radius: 18, y: 12)
    }
}

// ======================================================
// MARK: - Shared Header
// ======================================================
struct SilenceHeader: View {
    let title: String
    let subtitle: String
    let metric: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title3.weight(.semibold))
                    .foregroundColor(.white)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.nsMuted)
            }
            Spacer()
            Text(metric)
                .font(.title2.weight(.bold))
                .foregroundColor(.nsAccent)
        }
    }
}

// ======================================================
// MARK: - 1️⃣ Silence Sessions
// ======================================================
struct SilenceSessionListView: View {
    @EnvironmentObject var appData: SilenceSessionManager
    @State private var search = ""
    @State private var showAdd = false
    
    var filtered: [SilenceSessionEntry] {
        search.isEmpty ? appData.entries :
        appData.entries.filter {
            $0.soundSource.localizedCaseInsensitiveContains(search) ||
            $0.innerSoundPerception.localizedCaseInsensitiveContains(search)
        }
    }
    
    var body: some View {
        baseList(
            title: "Silence Sessions",
            items: filtered,
            showAdd: $showAdd
        ) { entry in
            SilenceSessionCard(entry: entry)
        } destination: { entry in
            AddEditSilenceSessionView(entryToEdit: entry)
                .environmentObject(appData)
        }
    }
}

struct SilenceSessionCard: View {
    let entry: SilenceSessionEntry
    var body: some View {
        SacredSilenceCard {
            VStack(alignment: .leading, spacing: 18) {
                SilenceHeader(
                    title: entry.soundSource,
                    subtitle: entry.sessionDate,
                    metric: "\(Int(entry.silenceDurationSeconds))s"
                )
                
                Divider().background(Color.nsAccent.opacity(0.25))
                
                Text("Inner Sound")
                    .font(.caption2)
                    .foregroundColor(.nsMuted)
                
                Text(entry.innerSoundPerception)
                    .foregroundColor(.white)
                
                Text("Calm Decay")
                    .font(.caption2)
                    .foregroundColor(.nsMuted)
                
                Text(entry.calmDecayPattern)
                    .font(.caption)
                    .foregroundColor(.nsMuted)
            }
        }
    }
}

// ======================================================
// MARK: - 2️⃣ Auditory Residue
// ======================================================
struct AuditoryResidueListView: View {
    @EnvironmentObject var appData: AuditoryResidueManager
    @State private var search = ""
    @State private var showAdd = false
    
    var filtered: [AuditoryResidueEntry] {
        search.isEmpty ? appData.entries :
        appData.entries.filter {
            $0.residueType.localizedCaseInsensitiveContains(search) ||
            $0.emotionalEffect.localizedCaseInsensitiveContains(search)
        }
    }
    
    var body: some View {
        baseList(
            title: "Auditory Residue",
            items: filtered,
            showAdd: $showAdd
        ) { entry in
            AuditoryResidueCard(entry: entry)
        } destination: { entry in
            AddEditAuditoryResidueView(entryToEdit: entry)
                .environmentObject(appData)
        }
    }
}

struct AuditoryResidueCard: View {
    let entry: AuditoryResidueEntry
    var body: some View {
        SacredSilenceCard {
            VStack(alignment: .leading, spacing: 18) {
                SilenceHeader(
                    title: entry.residueType,
                    subtitle: "After \(entry.priorSoundSource)",
                    metric: String(format: "%.1f", entry.intensityLevel)
                )
                
                Divider().background(Color.nsAccent.opacity(0.25))
                
                Text("Emotional Effect")
                    .font(.caption2)
                    .foregroundColor(.nsMuted)
                
                Text(entry.emotionalEffect)
                    .foregroundColor(.white)
            }
        }
    }
}

// ======================================================
// MARK: - 3️⃣ Inner Silence Depth
// ======================================================
struct InnerSilenceDepthListView: View {
    @EnvironmentObject var appData: InnerSilenceDepthManager
    @State private var search = ""
    @State private var showAdd = false
    
    var filtered: [InnerSilenceDepthEntry] {
        search.isEmpty ? appData.entries :
        appData.entries.filter {
            $0.postSilenceMentalState.localizedCaseInsensitiveContains(search) ||
            $0.innerNotes.localizedCaseInsensitiveContains(search)
        }
    }
    
    var body: some View {
        baseList(
            title: "Inner Silence",
            items: filtered,
            showAdd: $showAdd
        ) { entry in
            InnerSilenceDepthCard(entry: entry)
        } destination: { entry in
            AddEditInnerSilenceDepthView(entryToEdit: entry)
                .environmentObject(appData)
        }
    }
}

struct InnerSilenceDepthCard: View {
    let entry: InnerSilenceDepthEntry
    var body: some View {
        SacredSilenceCard {
            VStack(alignment: .leading, spacing: 18) {
                SilenceHeader(
                    title: entry.postSilenceMentalState,
                    subtitle: "Post Silence",
                    metric: String(format: "%.1f", entry.silenceDepthScore)
                )
                
                Divider().background(Color.nsAccent.opacity(0.25))
                
                Text("Notes")
                    .font(.caption2)
                    .foregroundColor(.nsMuted)
                
                Text(entry.innerNotes)
                    .foregroundColor(.white)
                    .lineLimit(4)
            }
        }
    }
}

// ======================================================
// MARK: - 4️⃣ Silence Archive
// ======================================================
struct SilenceArchiveListView: View {
    @EnvironmentObject var appData: SilenceArchiveManager
    @State private var search = ""
    @State private var showAdd = false
    
    var filtered: [SilenceArchiveEntry] {
        search.isEmpty ? appData.entries :
        appData.entries.filter {
            $0.archivePeriod.localizedCaseInsensitiveContains(search) ||
            $0.keyInsights.localizedCaseInsensitiveContains(search)
        }
    }
    
    var body: some View {
        baseList(
            title: "Silence Archives",
            items: filtered,
            showAdd: $showAdd
        ) { entry in
            SilenceArchiveCard(entry: entry)
        } destination: { entry in
            AddEditSilenceArchiveView(entryToEdit: entry)
                .environmentObject(appData)
        }
    }
}

struct SilenceArchiveCard: View {
    let entry: SilenceArchiveEntry
    var body: some View {
        SacredSilenceCard {
            VStack(alignment: .leading, spacing: 18) {
                SilenceHeader(
                    title: entry.archivePeriod,
                    subtitle: "Archive Summary",
                    metric: "\(Int(entry.avgSilenceDurationSeconds))s"
                )
                
                Divider().background(Color.nsAccent.opacity(0.25))
                
                Text("Key Insights")
                    .font(.caption2)
                    .foregroundColor(.nsMuted)
                
                Text(entry.keyInsights)
                    .foregroundColor(.white)
                    .lineLimit(4)
            }
        }
    }
}

// ======================================================
// MARK: - Shared List Wrapper
// ======================================================
func baseList<T: Identifiable, Card: View, Dest: View>(
    title: String,
    items: [T],
    showAdd: Binding<Bool>,
    @ViewBuilder card: @escaping (T) -> Card,
    @ViewBuilder destination: @escaping (T) -> Dest
) -> some View {
    NavigationView {
        ZStack {
            Color.nsBg.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 34) {
                    ForEach(items) { item in
                        NavigationLink {
                            destination(item)
                        } label: {
                            card(item).padding(.horizontal)
                        }
                    }
                }
                .padding(.vertical, 36)
            }
        }
        .navigationTitle(title)
        .searchable(text: .constant(""))
        .toolbar {
            Button {
                showAdd.wrappedValue = true
            } label: {
                Image(systemName: "plus.circle.fill")
                    .foregroundColor(.nsAccent)
            }
        }
    }
}
