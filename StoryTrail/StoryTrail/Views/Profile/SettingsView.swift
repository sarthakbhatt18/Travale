import SwiftUI

struct SettingsView: View {
    @Environment(AppState.self) private var app

    private let rows: [(String, String)] = [
        ("Account", "person.fill"), ("Privacy", "lock.fill"), ("Notifications", "bell.fill"),
        ("Preferences", "slider.horizontal.3"), ("Data-saving and offline", "arrow.down.circle.fill"),
        ("Appearance & Theme", "paintbrush.fill"), ("Language & Region", "globe"),
        ("Devices", "iphone"), ("Accessibility", "accessibility"), ("Help & Support", "questionmark.circle.fill")
    ]

    var body: some View {
        List {
            Section("Your account") {
                ForEach(rows, id: \.0) { row in
                    NavigationLink { Text(row.0).font(.title.bold()).navigationTitle(row.0) } label: {
                        Label(row.0, systemImage: row.1)
                    }
                }
            }
            Section {
                Button("Log Out", role: .destructive) { app.isSignedIn = false }
            }
        }
        .navigationTitle("Settings")
    }
}
