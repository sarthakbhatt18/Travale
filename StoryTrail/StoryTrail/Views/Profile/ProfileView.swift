import SwiftUI

struct ProfileView: View {
    @State private var showNewList = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 14) {
                        Image(systemName: "person.crop.circle.fill").font(.system(size: 56)).foregroundStyle(Color.brandGreen)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Aman Sharma").font(.title3.bold())
                            Text("15 Trips Done · 92 Stories Heard").font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                Section("My Lists") {
                    NavigationLink { LikedStoriesView() } label: { Label("Liked Stories", systemImage: "heart.fill") }
                    NavigationLink { NatureEscapesView() } label: { Label("Nature Escapes · 3 Places", systemImage: "leaf.fill") }
                    Button { showNewList = true } label: { Label("New list", systemImage: "plus") }
                }
                Section {
                    NavigationLink { SettingsView() } label: { Label("Settings", systemImage: "gearshape.fill") }
                }
            }
            .navigationTitle("Profile")
            .sheet(isPresented: $showNewList) { NewListSheet() }
        }
    }
}

struct NewListSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var details = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Name & Details") {
                    TextField("Name", text: $name)
                    TextField("Description", text: $details, axis: .vertical)
                }
                Section { Button("Add Photo") {} }
            }
            .navigationTitle("My Lists")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save") { dismiss() }.disabled(name.isEmpty) }
            }
        }
        .presentationDetents([.medium])
    }
}
