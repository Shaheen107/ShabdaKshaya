

import SwiftUI

// ======================================================
// MARK: - App Entry Tabs
// ======================================================
struct NaadaSilenceMainView: View {
    @StateObject var sessionManager = SilenceSessionManager()
    @StateObject var residueManager = AuditoryResidueManager()
    @StateObject var depthManager = InnerSilenceDepthManager()
    @StateObject var archiveManager = SilenceArchiveManager()
    
    var body: some View {
        TabView {
            SilenceSessionListView()
                .environmentObject(sessionManager)
                .tabItem { Label("Sessions", systemImage: "speaker.slash.fill") }
            
            AuditoryResidueListView()
                .environmentObject(residueManager)
                .tabItem { Label("Residue", systemImage: "waveform") }
            
            InnerSilenceDepthListView()
                .environmentObject(depthManager)
                .tabItem { Label("Depth", systemImage: "circle.dashed") }
            
            SilenceArchiveListView()
                .environmentObject(archiveManager)
                .tabItem { Label("Archive", systemImage: "archivebox.fill") }
        }
        .accentColor(.nsAccent)
    }
}
